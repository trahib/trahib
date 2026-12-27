import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/branch_model.dart';

class BranchService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _col = 'branches';

  static Stream<List<Branch>> streamBranches() {
    return _db.collection(_col).snapshots().map((snap) {
      final list = snap.docs.map((d) => Branch.fromMap(d.data(), d.id)).toList();
      list.sort((a, b) {
        final byOrder = a.sortOrder.compareTo(b.sortOrder);
        return byOrder != 0 ? byOrder : a.name.compareTo(b.name);
      });
      return list;
    });
  }

  static Future<void> addBranch(Branch branch) async {
    await _db.collection(_col).add(branch.toMap());
  }

  static Future<void> updateBranch(Branch branch) async {
    await _db.collection(_col).doc(branch.id).update(branch.toMap());
  }

  static Future<void> deleteBranch(String id) async {
    await _db.collection(_col).doc(id).delete();
  }
}
