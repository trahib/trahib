import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/menu_item_model.dart';
import '../../../core/providers/favorites_provider.dart';
import '../../../shared/widgets/brand.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../providers/menu_provider.dart';
import '../widgets/menu_item_card.dart';

// المفضلة: الأصناف التي ضغط العميل على قلبها، محفوظة في متصفحه
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favs = ref.watch(favoritesProvider);
    final itemsAsync = ref.watch(menuItemsStreamProvider(null));
    final items = (itemsAsync.valueOrNull ?? const <MenuItemModel>[])
        .where((i) => favs.contains(i.id))
        .toList();

    return BrandWidthFrame(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('المفضلة'),
          centerTitle: true,
          backgroundColor: AppColors.background,
          elevation: 0,
        ),
        body: itemsAsync.isLoading && !itemsAsync.hasValue
            ? const LoadingWidget()
            : items.isEmpty
                ? EmptyState(
                    icon: Icons.favorite_border_rounded,
                    message: 'لا توجد أصناف في المفضلة\nاضغط على القلب بجانب أي صنف لإضافته',
                    actionLabel: 'تصفّح المنيو',
                    onAction: () => context.go('/home'),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                    children: [for (final i in items) MenuItemListCard(item: i)],
                  ),
      ),
    );
  }
}
