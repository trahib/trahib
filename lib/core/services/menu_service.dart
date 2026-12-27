import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import '../constants/app_config.dart';
import '../models/category_model.dart';
import '../models/menu_item_model.dart';
import '../models/option_group_model.dart';
import 'cloudinary_service.dart';

class MenuService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _colCategories = 'categories';
  static const String _colItems = 'menu_items';
  static const _uuid = Uuid();

  // ─── Categories ───────────────────────────────────────────────
  static Stream<List<CategoryModel>> streamCategories() {
    return _db
        .collection(_colCategories)
        .orderBy('sortOrder')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => CategoryModel.fromMap(d.data(), d.id)).toList());
  }

  static Future<String> addCategory(CategoryModel cat) async {
    final ref = _db.collection(_colCategories).doc();
    await ref.set(CategoryModel(
      id: ref.id,
      name: cat.name,
      icon: cat.icon,
      imageUrl: cat.imageUrl,
      sortOrder: cat.sortOrder,
      isActive: cat.isActive,
    ).toMap());
    return ref.id;
  }

  static Future<void> updateCategory(CategoryModel cat) async {
    await _db.collection(_colCategories).doc(cat.id).update(cat.toMap());
  }

  // لا تُحذف فئة فيها أصناف، لأن الحذف نهائي ولا نسخة احتياطية للرجوع إليها
  static Future<void> deleteCategory(String catId) async {
    final items = await _db
        .collection(_colItems)
        .where('categoryId', isEqualTo: catId)
        .limit(1)
        .get();
    if (items.docs.isNotEmpty) {
      throw Exception('الفئة فيها أصناف. انقلها لفئة أخرى أو احذفها أولاً، أو أوقف الفئة لإخفائها');
    }
    await _db.collection(_colCategories).doc(catId).delete();
  }

  // ─── Menu Items ───────────────────────────────────────────────
  static Stream<List<MenuItemModel>> streamMenuItems({String? categoryId}) {
    Query<Map<String, dynamic>> q = _db.collection(_colItems);
    if (categoryId != null) q = q.where('categoryId', isEqualTo: categoryId);
    return q.orderBy('sortOrder').snapshots().map((snap) =>
        snap.docs.map((d) => MenuItemModel.fromMap(d.data(), d.id)).toList());
  }

  static Stream<List<MenuItemModel>> streamAvailableItems({String? categoryId}) {
    Query<Map<String, dynamic>> q =
        _db.collection(_colItems).where('isAvailable', isEqualTo: true);
    if (categoryId != null) q = q.where('categoryId', isEqualTo: categoryId);
    return q.orderBy('sortOrder').snapshots().map((snap) =>
        snap.docs.map((d) => MenuItemModel.fromMap(d.data(), d.id)).toList());
  }

  // الصنف المنسوخ يشارك صورة الأصلي. عند الحذف أو الاستبدال لا تُحذف الصورة من
  // Cloudinary إن كان صنف آخر يستخدمها، ويُحتفظ بها أيضاً إن تعذّر التأكد.
  static Future<void> deleteItemImageIfUnused(String? imageUrl, String itemId) async {
    if (imageUrl == null || imageUrl.isEmpty) return;
    try {
      final snap = await _db
          .collection(_colItems)
          .where('imageUrl', isEqualTo: imageUrl)
          .limit(2)
          .get();
      if (snap.docs.any((d) => d.id != itemId)) return;
    } catch (_) {
      return;
    }
    await CloudinaryService.deleteImage(imageUrl);
  }

  static Future<String> addMenuItem(MenuItemModel item) async {
    final ref = _db.collection(_colItems).doc();
    final newItem = item.copyWith();
    final map = newItem.toMap();
    await ref.set({...map, 'id': ref.id});
    return ref.id;
  }

  // original هو الصنف كما فُتحت به نافذة التعديل، حتى لا يلغي الحفظ توقيفات المطبخ
  static Future<void> updateMenuItem(MenuItemModel item, {required MenuItemModel original}) {
    final ref = _db.collection(_colItems).doc(item.id);
    return _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      final latest = MenuItemModel.fromMap(snap.data() ?? const {}, item.id);
      final merged = snap.exists
          ? item.withLatestAvailability(original: original, latest: latest)
          : item;
      tx.update(ref, {...merged.toMap(), 'linkedTemplateIds': FieldValue.delete()});
    });
  }

  static Future<void> deleteMenuItem(String itemId) async {
    await _db.collection(_colItems).doc(itemId).delete();
  }

  // عبر الخادم كشاشة المطبخ، فيُسجَّل من أوقفه ويصل تنبيهه في البوت باسمه
  static Future<void> toggleItemAvailability(String itemId, bool available) async {
    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (token == null) throw Exception('سجّل الدخول من جديد');
    final res = await http.post(
      Uri.parse('$kWorkerUrl/menu/availability'),
      headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
      body: jsonEncode({
        'items': [
          {'id': itemId, 'isAvailable': available}
        ],
      }),
    );
    if (res.statusCode != 200) {
      String? message;
      try {
        message = (jsonDecode(res.body) as Map<String, dynamic>)['message'] as String?;
      } catch (_) {}
      throw Exception(message ?? 'تعذّر الحفظ، حاول مجدداً');
    }
  }

  static Future<Map<String, int>> getCategoryItemCounts() async {
    final snap = await _db.collection(_colItems).get();
    final counts = <String, int>{};
    for (final doc in snap.docs) {
      final catId = doc.data()['categoryId'] as String? ?? '';
      counts[catId] = (counts[catId] ?? 0) + 1;
    }
    return counts;
  }

  // ─── Reorder ──────────────────────────────────────────────────
  static Future<void> reorderMenuItems(List<MenuItemModel> items) async {
    final batch = _db.batch();
    for (int i = 0; i < items.length; i++) {
      batch.update(_db.collection(_colItems).doc(items[i].id), {'sortOrder': i});
    }
    await batch.commit();
  }

  static Future<void> reorderCategories(List<CategoryModel> cats) async {
    final batch = _db.batch();
    for (int i = 0; i < cats.length; i++) {
      batch.update(_db.collection(_colCategories).doc(cats[i].id), {'sortOrder': i});
    }
    await batch.commit();
  }
}
