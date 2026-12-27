import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/models/combo_model.dart';
import '../../../core/models/menu_item_model.dart';
import '../../../core/models/promo_banner_model.dart';
import '../../../core/services/cloudinary_service.dart';
import '../../../shared/widgets/brand.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../providers/menu_provider.dart';
import '../widgets/menu_item_card.dart';
import '../widgets/order_mode_widgets.dart';
import 'combo_detail_sheet.dart';

// العروض: بانرات المطعم، ثم الوجبات، ثم الأصناف المخفّضة
class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  void _openBanner(BuildContext context, WidgetRef ref, PromoBannerModel b) {
    if (b.linkId == null) return;
    if (b.linkType == BannerLinkType.item) {
      context.push('/item/${b.linkId}');
    } else if (b.linkType == BannerLinkType.category) {
      ref.read(pendingMenuCategoryProvider.notifier).state = b.linkId;
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannersAsync = ref.watch(activeBannersStreamProvider);
    final banners = bannersAsync.valueOrNull ?? const <PromoBannerModel>[];
    final combos = ref.watch(activeCombosProvider).valueOrNull ?? const <ComboModel>[];
    final items = ref.watch(menuItemsStreamProvider(null)).valueOrNull ?? const <MenuItemModel>[];
    final discounted = items.where((i) => i.isAvailable && i.hasDiscount && !i.priceHidden).toList();
    final loading = bannersAsync.isLoading && !bannersAsync.hasValue;
    final empty = banners.isEmpty && combos.isEmpty && discounted.isEmpty;

    return BrandWidthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('العروض'),
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.background,
          elevation: 0,
        ),
        body: loading
            ? const LoadingWidget()
            : empty
                ? const EmptyState(icon: Icons.local_offer_outlined, message: 'لا توجد عروض حالياً، تابعنا قريباً')
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      for (final b in banners) ...[
                        _BannerCard(banner: b, onTap: () => _openBanner(context, ref, b)),
                        const SizedBox(height: 14),
                      ],
                      if (combos.isNotEmpty) ...[
                        const _Heading('الوجبات'),
                        for (final c in combos) _ComboTile(combo: c),
                        const SizedBox(height: 8),
                      ],
                      if (discounted.isNotEmpty) ...[
                        const _Heading('خصومات'),
                        for (final i in discounted) MenuItemListCard(item: i),
                      ],
                      const BrandDivider(padding: EdgeInsets.fromLTRB(40, 20, 40, 0)),
                    ],
                  ),
        bottomNavigationBar: const CustomerBottomNav(current: CustomerTab.offers),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  final String text;
  const _Heading(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 10, 2, 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: AppColors.burgundy, fontSize: 17, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final PromoBannerModel banner;
  final VoidCallback onTap;
  const _BannerCard({required this.banner, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final linked = banner.linkId != null && banner.linkType != BannerLinkType.none;
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: linked ? onTap : null,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 8,
                child: CachedNetworkImage(
                  imageUrl: CloudinaryService.optimized(banner.imageUrl, width: 900),
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: AppColors.goldSoft),
                  errorWidget: (_, __, ___) => Container(
                    color: AppColors.goldSoft,
                    child: Icon(Icons.local_offer_outlined, color: AppColors.gold, size: 40),
                  ),
                ),
              ),
              if (linked)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Row(
                    children: [
                      Text(
                        banner.linkType == BannerLinkType.item ? 'اطلبه الآن' : 'تصفّح القسم',
                        style: TextStyle(color: AppColors.burgundy, fontWeight: FontWeight.w800),
                      ),
                      const Spacer(),
                      Icon(Icons.arrow_back_ios_new_rounded, size: 15, color: AppColors.burgundy),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComboTile extends StatelessWidget {
  final ComboModel combo;
  const _ComboTile({required this.combo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.24)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => showComboSheet(context, combo),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: combo.imageUrl != null && combo.imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: CloudinaryService.optimized(combo.imageUrl, width: 300),
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: AppColors.goldSoft,
                          child: Icon(Icons.fastfood_outlined, color: AppColors.gold, size: 34),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(combo.name,
                        style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800, fontSize: 15)),
                    if ((combo.description ?? '').isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(combo.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: AppColors.textHint, fontSize: 12)),
                    ],
                    const SizedBox(height: 8),
                    Text('${combo.price.toStringAsFixed(0)} ${AppStrings.sar}',
                        style: TextStyle(color: AppColors.burgundy, fontWeight: FontWeight.w800, fontSize: 16)),
                  ],
                ),
              ),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: AppColors.burgundy, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
