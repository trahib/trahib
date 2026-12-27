import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/order_model.dart';
import '../../../core/providers/branch_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/theme/k_design.dart';
import '../../../shared/widgets/brand.dart';
import '../../../shared/widgets/install_app_button.dart';
import '../widgets/order_mode_widgets.dart';

class OrderTypeScreen extends ConsumerWidget {
  const OrderTypeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final logoUrl = ref.watch(settingsStreamProvider).valueOrNull?.logoUrl;
    // قبل وصول إعدادات المطعم لا يُعرض التوصيل بالقيمة الافتراضية، فلا يظهر متاحاً ثم «قريباً»
    final loaded = ref.watch(settingsStreamProvider).hasValue;
    final deliveryEnabled = loaded && settings.deliveryEnabled;
    final carEnabled = loaded && settings.carPickupEnabled;
    // تحميل الفروع مبكراً ليُعرف إن كان العميل يحتاج اختيار فرع
    ref.watch(branchesProvider);

    void select(OrderType type) => chooseOrderType(context, ref, type);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // الباترن التراثي على حافتي الشاشة فقط، بعيداً عن المحتوى
          const Positioned(top: 0, left: 0, right: 0, child: HeritagePattern(height: 14, opacity: 0.7)),
          const Positioned(bottom: 0, left: 0, right: 0, child: HeritagePattern(height: 14, opacity: 0.7)),
          SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // الشعار الرسمي (أو المرفوع من شاشة المظهر) بنسبه الأصلية
                  BrandLogo(height: 168, networkUrl: logoUrl),
                  const BrandDivider(padding: EdgeInsets.fromLTRB(48, 18, 48, 18)),

                  Text(
                    'اختر نوع الطلب',
                    style: TextStyle(
                      color: AppColors.burgundy,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'كيف تريد استلام طلبك؟',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 32),

                  // استلام من الفرع — دائماً نشط
                  _TypeCard(
                    title: 'استلام من الفرع',
                    subtitle: 'اطلب واستلم طلبك من الفرع مباشرة',
                    icon: Icons.storefront_outlined,
                    enabled: true,
                    onTap: () => select(OrderType.pickup),
                  ),
                  const SizedBox(height: 14),

                  // استلام من السيارة — يُخفى إن أوقفه المدير
                  if (carEnabled) ...[
                    _TypeCard(
                      title: 'استلام من السيارة',
                      subtitle: 'انتظر في سيارتك ونوصله لك عند الفرع',
                      icon: Icons.directions_car_filled_outlined,
                      enabled: true,
                      onTap: () => select(OrderType.car),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // توصيل — يعتمد على إعدادات الأدمن
                  AnimatedOpacity(
                    opacity: loaded ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: _TypeCard(
                    title: 'التوصيل للمنزل',
                    subtitle: deliveryEnabled
                        ? 'نوصّل إليك أينما كنت في نطاق الخدمة'
                        : 'سيكون متاحاً قريباً',
                    icon: Icons.delivery_dining_outlined,
                    enabled: deliveryEnabled,
                    badge: deliveryEnabled ? null : 'قريباً',
                    onTap: deliveryEnabled ? () => select(OrderType.delivery) : null,
                  ),
                  ),
                  const InstallAppButton(),
                ],
              ),
            ),
          ),
        ),
      ),
        ],
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool enabled;
  final String? badge;
  final VoidCallback? onTap;

  const _TypeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.enabled,
    this.badge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final d = KDesign.of(context);
    final radius = d.modern ? KDesign.radius : 20.0;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedOpacity(
          opacity: enabled ? 1.0 : 0.45,
          duration: const Duration(milliseconds: 200),
          child: Container(
            // ظل صلب بإطار في نمط الملصق، والبطاقة نفسها كما هي في النمط الهادئ
            decoration: d.modern ? d.box(shadow: enabled) : null,
            child: Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(radius),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(radius),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: d.modern
                    ? null
                    : BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: enabled
                        ? AppColors.gold.withValues(alpha: 0.55)
                        : AppColors.gold.withValues(alpha: 0.2),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: d.modern
                          ? BoxDecoration(color: d.fill, borderRadius: BorderRadius.circular(16))
                          : BoxDecoration(
                        color: enabled ? AppColors.goldSoft : AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        icon,
                        color: d.modern
                            ? d.ink
                            : enabled ? AppColors.purple : AppColors.textSecondary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: enabled
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (enabled)
                      Icon(
                        Icons.arrow_forward_ios,
                        color: d.modern ? d.ink : AppColors.purple,
                        size: 16,
                      ),
                  ],
                ),
              ),
            ),
          ),
          ),
        ),

        // شارة "قريباً" في الزاوية العلوية
        if (badge != null)
          Positioned(
            top: -6,
            left: -6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.burgundy,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.burgundy.withValues(alpha: 0.35),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
