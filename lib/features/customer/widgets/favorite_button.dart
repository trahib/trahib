import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/providers/favorites_provider.dart';

// قلب المفضلة على الصنف: يضيفه أو يزيله من «المفضلة» في ملف العميل
class FavoriteButton extends ConsumerWidget {
  final String itemId;
  final double size;
  // على الصور: دائرة بيضاء خلف القلب ليبقى واضحاً
  final bool onImage;
  const FavoriteButton({super.key, required this.itemId, this.size = 22, this.onImage = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fav = ref.watch(favoritesProvider.select((s) => s.contains(itemId)));
    final icon = AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
      child: Icon(
        fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        key: ValueKey(fav),
        size: size,
        color: fav ? AppColors.burgundy : (onImage ? AppColors.textSecondary : AppColors.textHint),
      ),
    );
    return Semantics(
      button: true,
      label: fav ? 'إزالة من المفضلة' : 'إضافة إلى المفضلة',
      child: InkResponse(
        radius: size,
        onTap: () {
          ref.read(favoritesProvider.notifier).toggle(itemId);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(
              content: Text(fav ? 'أُزيل من المفضلة' : 'أُضيف إلى المفضلة'),
              duration: const Duration(milliseconds: 1200),
            ));
        },
        child: onImage
            ? Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 6)],
                ),
                child: icon,
              )
            : Padding(padding: const EdgeInsets.all(4), child: icon),
      ),
    );
  }
}
