import '../theme/brand_palette.dart';

// اللون الكئيب القديم → يُحوَّل تلقائياً للأفتح عند القراءة من Firestore
int _migrateInputColor(dynamic stored) {
  const _old = 0xFFEADFC8;
  const _new = 0xFFF5F0E6;
  if (stored == null) return BrandPalette.inputField;
  if (stored == _old) return _new;
  return stored as int;
}

enum MenuDisplayStyle { list, grid, horizontal }

enum CardStyle { rounded, sharp }

class AppThemeSettings {
  final int primaryColor;
  final int secondaryColor;
  // الذهبي الرملي: الحدود والزخارف والتفاصيل الصغيرة (هوية تراحيب)
  final int accentColor;
  final int backgroundColor;
  final int cardColor;
  final int textColor;
  // لون مربعات الكتابة (TextField) في كل التطبيق — كانت سابقاً بلا لون خاص
  // بها، تُشتق تلقائياً بتظليل خفيف جداً (6%) من لون الخلفية فتبدو رمادية
  // باهتة بلا هوية بصرية واضحة؛ الآن قابلة للتخصيص المباشر مثل بقية الألوان
  final int inputFieldColor;
  final String fontFamily;
  final CardStyle cardStyle;
  final MenuDisplayStyle menuDisplayStyle;
  // لون خلفية موحَّد لجميع أصناف الصور الشفافة — يُضبط مرة واحدة من شاشة المظهر
  final int transparentItemBgColor;

  const AppThemeSettings({
    this.primaryColor = BrandPalette.burgundy,
    this.secondaryColor = BrandPalette.burgundyDark,
    this.accentColor = BrandPalette.gold,
    this.backgroundColor = BrandPalette.ivory,
    this.cardColor = BrandPalette.white,
    this.textColor = BrandPalette.ink,
    this.inputFieldColor = BrandPalette.inputField,
    this.fontFamily = BrandPalette.font,
    this.cardStyle = CardStyle.rounded,
    this.menuDisplayStyle = MenuDisplayStyle.list,
    this.transparentItemBgColor = 0xFFFFFFFF,
  });

  // خطوط عربية مختارة تدعم Google Fonts
  static const List<String> availableFonts = [
    'Cairo',
    'Tajawal',
    'Almarai',
    'Changa',
    'ElMessiri',
    'Markazi Text',
    'Reem Kufi',
    'IBM Plex Sans Arabic',
  ];

  factory AppThemeSettings.fromMap(Map<String, dynamic> map) {
    return AppThemeSettings(
      primaryColor: map['primaryColor'] ?? BrandPalette.burgundy,
      secondaryColor: map['secondaryColor'] ?? BrandPalette.burgundyDark,
      accentColor: map['accentColor'] ?? BrandPalette.gold,
      backgroundColor: map['backgroundColor'] ?? BrandPalette.ivory,
      cardColor: map['cardColor'] ?? BrandPalette.white,
      textColor: map['textColor'] ?? BrandPalette.ink,
      // ترقية تلقائية: اللون الكئيب القديم 0xFFEADFC8 يُستبدل بالأفتح
      inputFieldColor: _migrateInputColor(map['inputFieldColor']),
      transparentItemBgColor: map['transparentItemBgColor'] ?? 0xFFFFFFFF,
      fontFamily: map['fontFamily'] ?? BrandPalette.font,
      cardStyle: CardStyle.values.firstWhere(
        (s) => s.name == (map['cardStyle'] ?? 'rounded'),
        orElse: () => CardStyle.rounded,
      ),
      menuDisplayStyle: MenuDisplayStyle.values.firstWhere(
        (s) => s.name == (map['menuDisplayStyle'] ?? 'list'),
        orElse: () => MenuDisplayStyle.list,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
      'accentColor': accentColor,
      'backgroundColor': backgroundColor,
      'cardColor': cardColor,
      'textColor': textColor,
      'inputFieldColor': inputFieldColor,
      'transparentItemBgColor': transparentItemBgColor,
      'fontFamily': fontFamily,
      'cardStyle': cardStyle.name,
      'menuDisplayStyle': menuDisplayStyle.name,
    };
  }

  AppThemeSettings copyWith({
    int? primaryColor,
    int? secondaryColor,
    int? accentColor,
    int? backgroundColor,
    int? cardColor,
    int? textColor,
    int? inputFieldColor,
    int? transparentItemBgColor,
    String? fontFamily,
    CardStyle? cardStyle,
    MenuDisplayStyle? menuDisplayStyle,
  }) {
    return AppThemeSettings(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      accentColor: accentColor ?? this.accentColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      cardColor: cardColor ?? this.cardColor,
      textColor: textColor ?? this.textColor,
      inputFieldColor: inputFieldColor ?? this.inputFieldColor,
      transparentItemBgColor: transparentItemBgColor ?? this.transparentItemBgColor,
      fontFamily: fontFamily ?? this.fontFamily,
      cardStyle: cardStyle ?? this.cardStyle,
      menuDisplayStyle: menuDisplayStyle ?? this.menuDisplayStyle,
    );
  }
}
