import 'dart:convert';
import 'dart:html' as html;

import 'package:flutter_riverpod/flutter_riverpod.dart';

// الأصناف المفضلة للعميل: معرّفاتها محفوظة في متصفحه، فلا تحتاج تسجيل دخول
const _favKey = 'app_favorites';

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super(_load());

  static Set<String> _load() {
    try {
      final raw = html.window.localStorage[_favKey];
      if (raw == null || raw.isEmpty) return <String>{};
      return (jsonDecode(raw) as List).map((e) => e.toString()).toSet();
    } catch (_) {
      return <String>{};
    }
  }

  void _save() => html.window.localStorage[_favKey] = jsonEncode(state.toList());

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    state = next;
    _save();
  }
}

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier();
});
