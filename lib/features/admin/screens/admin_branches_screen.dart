import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/branch_model.dart';
import '../../../core/providers/branch_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/branch_service.dart';
import '../../../core/services/settings_service.dart';
import '../../../shared/utils/async_utils.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../customer/models/delivery_location_result.dart';
import '../../customer/screens/delivery_location_picker_screen.dart';
import '../widgets/admin_nav_list.dart';
import '../widgets/settings_form.dart';

// الفروع: يضيفها المدير بنفسه، والعميل يختار فرعه قبل الطلب.
// بلا فروع يعمل المطعم كفرع واحد كما كان.
class AdminBranchesScreen extends ConsumerWidget {
  const AdminBranchesScreen({super.key});

  Future<void> _setCarPickup(bool v) async {
    final current = await SettingsService.getSettings();
    await SettingsService.updateSettings(current.copyWith(carPickupEnabled: v));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final branchesAsync = ref.watch(allBranchesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الفروع وطرق الاستلام'),
        leading: const AdminBackButton('/admin/settings'),
        actions: [
          IconButton(
            onPressed: () => showDialog(context: context, builder: (_) => const _BranchDialog()),
            icon: const Icon(Icons.add_business_outlined),
            tooltip: 'إضافة فرع',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SettingsSectionTitle(title: 'طرق الاستلام', icon: Icons.directions_car_outlined),
          _Card(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: settings.carPickupEnabled,
              activeColor: AppColors.purple,
              onChanged: (v) => runOrShowError(context, () => _setCarPickup(v)),
              title: Text('الاستلام من السيارة',
                  style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
              subtitle: Text('العميل يكتب نوع سيارته ولونها ولوحتها، وينتظر عند الفرع',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ),
          ),
          const SizedBox(height: 20),
          const SettingsSectionTitle(title: 'الفروع', icon: Icons.storefront_outlined),
          branchesAsync.when(
            loading: () => const LoadingWidget(),
            error: (e, _) => Text('تعذّر تحميل الفروع: $e', style: TextStyle(color: AppColors.error)),
            data: (branches) {
              if (branches.isEmpty) {
                return _Card(
                  child: Column(
                    children: [
                      Icon(Icons.storefront_outlined, size: 40, color: AppColors.gold),
                      const SizedBox(height: 8),
                      Text('لا توجد فروع بعد',
                          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(
                        'المطعم يعمل الآن كفرع واحد. أضف فروعك ليختار العميل فرعه قبل الطلب.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () => showDialog(context: context, builder: (_) => const _BranchDialog()),
                        icon: const Icon(Icons.add),
                        label: const Text('إضافة فرع'),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                children: [for (final b in branches) _BranchTile(branch: b)],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.24)),
      ),
      child: child,
    );
  }
}

class _BranchTile extends StatelessWidget {
  final Branch branch;
  const _BranchTile({required this.branch});

  Future<void> _delete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الفرع'),
        content: Text('حذف «${branch.name}»؟ الطلبات القديمة تبقى باسمه.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('حذف', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await runOrShowError(context, () => BranchService.deleteBranch(branch.id), successMessage: 'تم حذف الفرع');
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = !branch.isActive
        ? AppColors.textSecondary
        : branch.acceptingOrders
            ? AppColors.success
            : AppColors.error;
    final statusText = !branch.isActive ? 'مخفي' : branch.acceptingOrders ? 'يستقبل الطلبات' : 'متوقف مؤقتاً';
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.storefront, color: AppColors.purple),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(branch.name,
                        style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800, fontSize: 15)),
                    if (branch.address.isNotEmpty)
                      Text(branch.address, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(statusText,
                    style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          if (!branch.hasLocation)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('لم يُحدَّد موقعه على الخريطة، فلن تظهر المسافة للعميل',
                  style: TextStyle(color: AppColors.warning, fontSize: 11)),
            ),
          const Divider(height: 18),
          Row(
            children: [
              Expanded(
                child: _MiniSwitch(
                  label: 'ظاهر للعملاء',
                  value: branch.isActive,
                  onChanged: (v) => runOrShowError(
                      context, () => BranchService.updateBranch(branch.copyWith(isActive: v))),
                ),
              ),
              Expanded(
                child: _MiniSwitch(
                  label: 'يستقبل الطلبات',
                  value: branch.acceptingOrders,
                  onChanged: (v) => runOrShowError(
                      context, () => BranchService.updateBranch(branch.copyWith(acceptingOrders: v))),
                ),
              ),
              IconButton(
                tooltip: 'تعديل',
                icon: Icon(Icons.edit_outlined, color: AppColors.purple),
                onPressed: () => showDialog(context: context, builder: (_) => _BranchDialog(branch: branch)),
              ),
              IconButton(
                tooltip: 'حذف',
                icon: Icon(Icons.delete_outline, color: AppColors.error),
                onPressed: () => _delete(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniSwitch extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _MiniSwitch({required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.scale(
          scale: 0.8,
          child: Switch(value: value, activeColor: AppColors.purple, onChanged: onChanged),
        ),
        Flexible(
          child: Text(label, style: TextStyle(color: AppColors.textPrimary, fontSize: 12)),
        ),
      ],
    );
  }
}

class _BranchDialog extends StatefulWidget {
  final Branch? branch;
  const _BranchDialog({this.branch});

  @override
  State<_BranchDialog> createState() => _BranchDialogState();
}

class _BranchDialogState extends State<_BranchDialog> {
  late final _name = TextEditingController(text: widget.branch?.name ?? '');
  late final _address = TextEditingController(text: widget.branch?.address ?? '');
  late final _phone = TextEditingController(text: widget.branch?.phone ?? '');
  late final _order = TextEditingController(text: '${widget.branch?.sortOrder ?? 0}');
  late double? _lat = widget.branch?.lat;
  late double? _lng = widget.branch?.lng;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _phone.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _pickLocation() async {
    final result = await Navigator.of(context, rootNavigator: true).push<DeliveryLocationResult>(
      MaterialPageRoute(
        builder: (_) => DeliveryLocationPickerScreen(initialLat: _lat, initialLng: _lng),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _lat = result.lat;
      _lng = result.lng;
    });
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اكتب اسم الفرع')));
      return;
    }
    setState(() => _saving = true);
    final data = Branch(
      id: widget.branch?.id ?? '',
      name: name,
      address: _address.text.trim(),
      phone: _phone.text.trim(),
      lat: _lat,
      lng: _lng,
      isActive: widget.branch?.isActive ?? true,
      acceptingOrders: widget.branch?.acceptingOrders ?? true,
      sortOrder: int.tryParse(_order.text.trim()) ?? 0,
    );
    try {
      if (widget.branch == null) {
        await BranchService.addBranch(data);
      } else {
        await BranchService.updateBranch(data);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('تعذّر الحفظ: $e'),
          backgroundColor: AppColors.error,
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasLoc = _lat != null && _lng != null;
    return AlertDialog(
      title: Text(widget.branch == null ? 'إضافة فرع' : 'تعديل الفرع'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SettingsField(controller: _name, label: 'اسم الفرع', hint: 'مثال: فرع حي النرجس', icon: Icons.storefront),
              const SizedBox(height: 12),
              SettingsField(controller: _address, label: 'العنوان', hint: 'الحي، الشارع', icon: Icons.place_outlined),
              const SizedBox(height: 12),
              SettingsField(
                controller: _phone,
                label: 'جوال الفرع (اختياري)',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              SettingsField(
                controller: _order,
                label: 'الترتيب في القائمة',
                hint: '0 = الأول',
                icon: Icons.sort,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickLocation,
                icon: Icon(hasLoc ? Icons.check_circle : Icons.map_outlined,
                    color: hasLoc ? AppColors.success : AppColors.purple),
                label: Text(hasLoc ? 'تم تحديد الموقع (اضغط للتغيير)' : 'حدّد موقع الفرع على الخريطة'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _saving ? null : () => Navigator.pop(context), child: const Text('إلغاء')),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: _saving
              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('حفظ'),
        ),
      ],
    );
  }
}
