import 'dart:html' as html;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/branch_model.dart';
import '../services/branch_service.dart';

// كل الفروع (للإدارة)
final allBranchesProvider = StreamProvider<List<Branch>>((ref) {
  return BranchService.streamBranches();
});

// الفروع الظاهرة للعملاء
final branchesProvider = Provider<AsyncValue<List<Branch>>>((ref) {
  return ref.watch(allBranchesProvider).whenData((list) => list.where((b) => b.isActive).toList());
});

// الفرع الذي اختاره العميل: محفوظ في المتصفح، فيبقى بين الزيارات
const _branchKey = 'app_branch_id';

final selectedBranchIdProvider = StateProvider<String?>((ref) {
  ref.listenSelf((_, next) {
    if (next == null) {
      html.window.localStorage.remove(_branchKey);
    } else {
      html.window.localStorage[_branchKey] = next;
    }
  });
  return html.window.localStorage[_branchKey];
});

// الفرع المختار إن كان ما زال ظاهراً. بفرع واحد يُختار وحده
final selectedBranchProvider = Provider<Branch?>((ref) {
  final branches = ref.watch(branchesProvider).valueOrNull ?? const <Branch>[];
  if (branches.isEmpty) return null;
  final id = ref.watch(selectedBranchIdProvider);
  for (final b in branches) {
    if (b.id == id) return b;
  }
  return branches.length == 1 ? branches.first : null;
});

// هل يحتاج العميل أن يختار فرعاً قبل الطلب؟
final needsBranchChoiceProvider = Provider<bool>((ref) {
  final branches = ref.watch(branchesProvider).valueOrNull ?? const <Branch>[];
  return branches.length > 1 && ref.watch(selectedBranchProvider) == null;
});
