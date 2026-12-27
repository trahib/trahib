// فرع من فروع المطعم. العميل يختار فرعه قبل الطلب، والطلب يُحفظ باسم الفرع
// ليعرف المطبخ أين يُحضَّر. بلا فروع مسجّلة يعمل المطعم كفرع واحد.
class Branch {
  final String id;
  final String name;
  final String address;
  final String phone;
  final double? lat;
  final double? lng;
  // الفرع ظاهر للعملاء (الإيقاف يخفيه دون حذفه)
  final bool isActive;
  // يستقبل الطلبات الآن (إيقاف مؤقت من الإدارة، والفرع يظهر «مغلق»)
  final bool acceptingOrders;
  final int sortOrder;

  const Branch({
    required this.id,
    required this.name,
    this.address = '',
    this.phone = '',
    this.lat,
    this.lng,
    this.isActive = true,
    this.acceptingOrders = true,
    this.sortOrder = 0,
  });

  bool get hasLocation => lat != null && lng != null;

  factory Branch.fromMap(Map<String, dynamic> map, String id) {
    return Branch(
      id: id,
      name: (map['name'] ?? '').toString(),
      address: (map['address'] ?? '').toString(),
      phone: (map['phone'] ?? '').toString(),
      lat: (map['lat'] as num?)?.toDouble(),
      lng: (map['lng'] as num?)?.toDouble(),
      isActive: map['isActive'] != false,
      acceptingOrders: map['acceptingOrders'] != false,
      sortOrder: (map['sortOrder'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'address': address,
        'phone': phone,
        'lat': lat,
        'lng': lng,
        'isActive': isActive,
        'acceptingOrders': acceptingOrders,
        'sortOrder': sortOrder,
      };

  Branch copyWith({
    String? name,
    String? address,
    String? phone,
    double? lat,
    double? lng,
    bool? isActive,
    bool? acceptingOrders,
    int? sortOrder,
  }) {
    return Branch(
      id: id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      isActive: isActive ?? this.isActive,
      acceptingOrders: acceptingOrders ?? this.acceptingOrders,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
