import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/branch_model.dart';
import '../../../core/models/order_model.dart';
import '../../../core/models/settings_model.dart';
import '../../../core/providers/branch_provider.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/providers/delivery_location_cache_provider.dart';
import '../../../core/providers/order_type_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../providers/orders_provider.dart';

// طرق الطلب المتاحة الآن، بترتيب العرض: استلام، سيارة، توصيل
List<OrderType> availableOrderTypes(RestaurantSettings settings) => [
      OrderType.pickup,
      if (settings.carPickupEnabled) OrderType.car,
      if (settings.deliveryEnabled) OrderType.delivery,
    ];

IconData orderTypeIcon(OrderType t) {
  switch (t) {
    case OrderType.pickup:
      return Icons.storefront_outlined;
    case OrderType.car:
      return Icons.directions_car_filled_outlined;
    case OrderType.delivery:
      return Icons.delivery_dining_outlined;
  }
}

String orderTypeShortLabel(OrderType t) {
  switch (t) {
    case OrderType.pickup:
      return 'استلام';
    case OrderType.car:
      return 'استلام سيارة';
    case OrderType.delivery:
      return 'توصيل';
  }
}

// يحدّث طريقة الطلب، ثم يفتح اختيار الفرع إن لزم
void chooseOrderType(BuildContext context, WidgetRef ref, OrderType type, {String next = '/home'}) {
  ref.read(orderTypeProvider.notifier).state = type;
  if (ref.read(needsBranchChoiceProvider)) {
    context.go('/branches?next=${Uri.encodeComponent(next)}');
  } else {
    context.go(next);
  }
}

// موقع العميل لحساب بُعد الفروع. يطلب الإذن مرة، ويحفظ الموقع لشاشة التوصيل
Future<CachedLatLng?> requestUserLocation(WidgetRef ref) async {
  final cached = ref.read(cachedDeliveryLocationProvider);
  if (cached != null) return cached;
  try {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      return null;
    }
    final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    final loc = CachedLatLng(pos.latitude, pos.longitude);
    ref.read(cachedDeliveryLocationProvider.notifier).state = loc;
    return loc;
  } catch (_) {
    return null;
  }
}

double? branchDistanceKm(Branch b, CachedLatLng? me) {
  if (me == null || !b.hasLocation) return null;
  return Geolocator.distanceBetween(me.lat, me.lng, b.lat!, b.lng!) / 1000;
}

String formatKm(double km) => km < 1 ? '${(km * 1000).round()} م' : '${km.toStringAsFixed(km < 10 ? 1 : 0)} كم';

// ── المحدد الثلاثي: استلام · استلام سيارة · توصيل ─────────────────────────────
class OrderTypeSegmented extends ConsumerWidget {
  final ValueChanged<OrderType>? onChanged;
  const OrderTypeSegmented({super.key, this.onChanged});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final types = availableOrderTypes(settings);
    var selected = ref.watch(orderTypeProvider);
    if (!types.contains(selected)) selected = OrderType.pickup;

    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          for (final t in types)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  ref.read(orderTypeProvider.notifier).state = t;
                  onChanged?.call(t);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == t ? AppColors.burgundy : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: selected == t
                        ? [
                            BoxShadow(
                              color: AppColors.burgundy.withValues(alpha: 0.25),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            )
                          ]
                        : null,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(orderTypeIcon(t),
                            size: 17, color: selected == t ? Colors.white : AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          orderTypeShortLabel(t),
                          style: TextStyle(
                            color: selected == t ? Colors.white : AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: selected == t ? FontWeight.w800 : FontWeight.w600,
                          ),
                        ),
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

// ── رأس الصفحة: «الاستلام من · فرع X ▾» أو «التوصيل إلى · موقعك ▾» ───────────
class OrderLocationHeader extends ConsumerWidget {
  final VoidCallback? onDeliveryTap;
  const OrderLocationHeader({super.key, this.onDeliveryTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = ref.watch(orderTypeProvider);
    final branches = ref.watch(branchesProvider).valueOrNull ?? const <Branch>[];
    final branch = ref.watch(selectedBranchProvider);
    final settings = ref.watch(settingsProvider);
    final isDelivery = type == OrderType.delivery;
    final hasDeliverySpot = ref.watch(cachedDeliveryLocationProvider) != null;

    final caption = isDelivery
        ? 'التوصيل إلى'
        : type == OrderType.car
            ? 'الاستلام بالسيارة من'
            : 'الاستلام من';
    final value = isDelivery
        ? (hasDeliverySpot ? 'موقعك الحالي' : 'حدّد موقع التوصيل')
        : branch?.name ??
            (branches.length > 1
                ? 'اختر الفرع'
                : (settings.restaurantName.isNotEmpty ? settings.restaurantName : 'الفرع'));
    final canTap = isDelivery ? onDeliveryTap != null : branches.length > 1;

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: !canTap
          ? null
          : isDelivery
              ? onDeliveryTap
              : () => context.push('/branches'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(caption, style: TextStyle(color: AppColors.textSecondary, fontSize: 11.5)),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(isDelivery ? Icons.location_on_outlined : Icons.storefront_outlined,
                    size: 16, color: AppColors.burgundy),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.burgundy, fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                ),
                if (canTap) Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: AppColors.burgundy),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── الشريط السفلي: المنيو · العروض · السلة · طلباتي · ملفي ──────────────────
enum CustomerTab { menu, offers, cart, orders, profile }

class CustomerBottomNav extends ConsumerWidget {
  final CustomerTab current;
  final VoidCallback? onMenuTap;
  const CustomerBottomNav({super.key, required this.current, this.onMenuTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartItemCountProvider);
    final activeOrder = ref.watch(activeOrderProvider);

    void go(CustomerTab tab) {
      if (tab == current) {
        if (tab == CustomerTab.menu) onMenuTap?.call();
        return;
      }
      switch (tab) {
        case CustomerTab.menu:
          context.go('/home');
        case CustomerTab.offers:
          context.go('/offers');
        case CustomerTab.cart:
          context.push('/cart');
        case CustomerTab.orders:
          activeOrder != null ? context.push('/track/${activeOrder.id}') : context.push('/orders');
        case CustomerTab.profile:
          context.push('/profile');
      }
    }

    Widget item(CustomerTab tab, IconData icon, IconData activeIcon, String label, {int badge = 0, bool dot = false}) {
      final active = tab == current;
      final color = active ? AppColors.burgundy : AppColors.textHint;
      return Expanded(
        child: InkWell(
          onTap: () => go(tab),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(active ? activeIcon : icon, color: color, size: 24),
                  if (badge > 0)
                    Positioned(
                      top: -6,
                      left: -10,
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 18),
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: AppColors.burgundy,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: Text(
                          '$badge',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  if (dot)
                    Positioned(
                      top: -2,
                      left: -2,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        border: Border(top: BorderSide(color: AppColors.gold.withValues(alpha: 0.3))),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              item(CustomerTab.menu, Icons.restaurant_menu_outlined, Icons.restaurant_menu, 'المنيو'),
              item(CustomerTab.offers, Icons.local_offer_outlined, Icons.local_offer, 'العروض'),
              item(CustomerTab.cart, Icons.shopping_bag_outlined, Icons.shopping_bag, 'السلة', badge: cartCount),
              item(CustomerTab.orders, Icons.receipt_long_outlined, Icons.receipt_long, 'طلباتي',
                  dot: activeOrder != null),
              item(CustomerTab.profile, Icons.person_outline, Icons.person, 'ملفي'),
            ],
          ),
        ),
      ),
    );
  }
}
