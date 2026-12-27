import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../core/theme/k_design.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/gradient_container.dart';
import '../../auth/widgets/guest_checkout_sheet.dart';
import '../../../shared/widgets/brand.dart';
import '../../../core/providers/branch_provider.dart';
import '../widgets/order_mode_widgets.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _login(BuildContext context, WidgetRef ref) async {
    final user = await showCustomerLoginSheet(context);
    if (user == null) return;
    await ref.read(authProvider.notifier).login(user);
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تسجيل الخروج؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('تراجع')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('خروج'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    await ref.read(authProvider.notifier).logout();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    return BrandWidthFrame(child: Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.profile),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _AccountCard(
            phone: user?.phone,
            onLogin: () => _login(context, ref),
          ),
          const SizedBox(height: 24),
          const _GroupTitle('حسابي'),
          _MenuGroup(children: [
            _MenuRow(
              label: 'طلباتي',
              icon: Icons.receipt_long_outlined,
              onTap: () => context.push('/orders'),
            ),
            _MenuRow(
              label: 'المفضلة',
              icon: Icons.favorite_border_rounded,
              onTap: () => context.push('/favorites'),
            ),
            _MenuRow(
              label: 'الفرع المختار',
              icon: Icons.storefront_outlined,
              trailing: ref.watch(selectedBranchProvider)?.name,
              onTap: () => context.push('/branches'),
            ),
          ]),
          const SizedBox(height: 16),
          const _GroupTitle('المساعدة'),
          _MenuGroup(children: [
            _MenuRow(
              label: 'تواصل معنا',
              icon: Icons.support_agent_outlined,
              onTap: () => context.push('/support'),
            ),
          ]),
          const SizedBox(height: 16),
          const _GroupTitle('عن التطبيق'),
          _MenuGroup(children: [
            _MenuRow(
              label: 'سياسة الخصوصية',
              icon: Icons.privacy_tip_outlined,
              onTap: () => context.push('/legal/privacy_policy'),
            ),
            _MenuRow(
              label: 'الشروط والأحكام والاسترجاع',
              icon: Icons.gavel_outlined,
              onTap: () => context.push('/legal/terms_conditions'),
            ),
          ]),
          if (user != null) ...[
            const SizedBox(height: 16),
            _MenuGroup(children: [
              _MenuRow(
                label: 'تسجيل الخروج',
                icon: Icons.logout,
                color: AppColors.error,
                onTap: () => _logout(context, ref),
              ),
            ]),
          ],
          const BrandDivider(padding: EdgeInsets.fromLTRB(60, 28, 60, 0)),
        ],
      ),
      bottomNavigationBar: const CustomerBottomNav(current: CustomerTab.profile),
    ));
  }
}

class _GroupTitle extends StatelessWidget {
  final String text;
  const _GroupTitle(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(6, 0, 6, 8),
        child: Text(text,
            style: TextStyle(color: AppColors.burgundy, fontSize: 13.5, fontWeight: FontWeight.w800)),
      );
}

class _AccountCard extends StatelessWidget {
  final String? phone;
  final VoidCallback onLogin;
  const _AccountCard({required this.phone, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    final d = KDesign.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: d.modern
          ? d.box()
          : BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          GradientContainer(
            borderRadius: 50,
            padding: const EdgeInsets.all(18),
            child: const Icon(Icons.person_rounded, color: Colors.white, size: 38),
          ),
          const SizedBox(height: 14),
          if (phone != null)
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                phone!,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            )
          else
            AppButton(
              label: 'تسجيل الدخول',
              icon: Icons.login,
              width: double.infinity,
              onPressed: onLogin,
            ),
        ],
      ),
    );
  }
}

class _MenuGroup extends StatelessWidget {
  final List<Widget> children;
  const _MenuGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    final d = KDesign.of(context);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: d.modern
          ? d.box()
          : BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.22)),
      ),
      child: Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: d.modern ? 0 : 52,
                thickness: null,
                color: d.modern ? d.ink.withValues(alpha: 0.15) : AppColors.surfaceLight,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  final String? trailing;

  const _MenuRow({required this.label, required this.icon, required this.onTap, this.color, this.trailing});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: color == null ? AppColors.goldSoft : color!.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color ?? AppColors.burgundy, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                      color: color ?? AppColors.textPrimary, fontSize: 14.5, fontWeight: FontWeight.w600)),
            ),
            if (trailing != null)
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(trailing!, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
              ),
            if (color == null) Icon(Icons.chevron_left, color: AppColors.textHint, size: 20),
          ],
        ),
      ),
    );
  }
}
