import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/branch_model.dart';
import '../../../core/providers/branch_provider.dart';
import '../../../core/providers/delivery_location_cache_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../shared/widgets/brand.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../widgets/order_mode_widgets.dart';

// اختيار الفرع: قائمة الفروع بالمسافة من العميل وحالة كل فرع، ثم زر «تحديد»
class BranchPickerScreen extends ConsumerStatefulWidget {
  final String? next;
  const BranchPickerScreen({super.key, this.next});

  @override
  ConsumerState<BranchPickerScreen> createState() => _BranchPickerScreenState();
}

class _BranchPickerScreenState extends ConsumerState<BranchPickerScreen> {
  String? _picked;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _picked = ref.read(selectedBranchIdProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) => _locate());
  }

  Future<void> _locate() async {
    if (ref.read(cachedDeliveryLocationProvider) != null) return;
    setState(() => _locating = true);
    await requestUserLocation(ref);
    if (mounted) setState(() => _locating = false);
  }

  void _confirm() {
    if (_picked == null) return;
    ref.read(selectedBranchIdProvider.notifier).state = _picked;
    final next = widget.next;
    if (next != null && next.isNotEmpty) {
      context.go(next);
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final branchesAsync = ref.watch(branchesProvider);
    final me = ref.watch(cachedDeliveryLocationProvider);
    final settings = ref.watch(settingsProvider);
    final restaurantOpen = settings.effectivelyOpen;

    return BrandWidthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('اختر الفرع'),
          centerTitle: true,
          backgroundColor: AppColors.background,
          elevation: 0,
        ),
        body: branchesAsync.when(
          loading: () => const LoadingWidget(),
          error: (e, _) => EmptyState(
            icon: Icons.storefront_outlined,
            message: 'تعذّر تحميل الفروع، حاول مجدداً',
            actionLabel: 'إعادة المحاولة',
            onAction: () => ref.invalidate(allBranchesProvider),
          ),
          data: (branches) {
            if (branches.isEmpty) {
              return const EmptyState(icon: Icons.storefront_outlined, message: 'لا توجد فروع متاحة حالياً');
            }
            final sorted = [...branches];
            if (me != null) {
              sorted.sort((a, b) {
                final da = branchDistanceKm(a, me) ?? double.infinity;
                final db = branchDistanceKm(b, me) ?? double.infinity;
                return da.compareTo(db);
              });
            }
            return Column(
              children: [
                if (_locating)
                  const LinearProgressIndicator(minHeight: 2)
                else if (me == null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: TextButton.icon(
                      onPressed: _locate,
                      icon: Icon(Icons.my_location, size: 18, color: AppColors.burgundy),
                      label: Text('اعرض أقرب فرع لموقعي',
                          style: TextStyle(color: AppColors.burgundy, fontWeight: FontWeight.w700)),
                    ),
                  ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    itemCount: sorted.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final b = sorted[i];
                      final km = branchDistanceKm(b, me);
                      return _BranchCard(
                        branch: b,
                        distanceKm: km,
                        nearest: me != null && i == 0 && km != null,
                        open: restaurantOpen && b.acceptingOrders,
                        selected: _picked == b.id,
                        onTap: () => setState(() => _picked = b.id),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: _picked == null ? null : _confirm,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.burgundy,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('تحديد', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            ),
          ),
        ),
      ),
    );
  }
}

class _BranchCard extends StatelessWidget {
  final Branch branch;
  final double? distanceKm;
  final bool nearest;
  final bool open;
  final bool selected;
  final VoidCallback onTap;

  const _BranchCard({
    required this.branch,
    required this.distanceKm,
    required this.nearest,
    required this.open,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppColors.burgundy : AppColors.gold.withValues(alpha: 0.3),
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(color: AppColors.goldSoft, borderRadius: BorderRadius.circular(12)),
                child: Icon(Icons.storefront, color: AppColors.burgundy),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            branch.name,
                            style: TextStyle(color: AppColors.textPrimary, fontSize: 15.5, fontWeight: FontWeight.w800),
                          ),
                        ),
                        if (nearest) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.goldSoft,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.gold.withValues(alpha: 0.5)),
                            ),
                            child: Text('الأقرب',
                                style: TextStyle(color: AppColors.burgundy, fontSize: 10.5, fontWeight: FontWeight.w800)),
                          ),
                        ],
                      ],
                    ),
                    if (branch.address.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(branch.address, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                    ],
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: open ? AppColors.success : AppColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(open ? 'مفتوح' : 'مغلق',
                                style: TextStyle(
                                    color: open ? AppColors.success : AppColors.error,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                        if (distanceKm != null)
                          Text('يبعد ${formatKm(distanceKm!)} عن موقعك',
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        if (branch.hasLocation)
                          InkWell(
                            onTap: () => launchUrl(
                              Uri.parse('https://www.google.com/maps/search/?api=1&query=${branch.lat},${branch.lng}'),
                              mode: LaunchMode.externalApplication,
                            ),
                            child: Text('الموقع على الخريطة',
                                style: TextStyle(
                                    color: AppColors.burgundy,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    decoration: TextDecoration.underline)),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Radio<bool>(
                value: true,
                groupValue: selected,
                activeColor: AppColors.burgundy,
                onChanged: (_) => onTap(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
