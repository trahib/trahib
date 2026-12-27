// هوية مطاعم تراحيب الرسمية — المرجع الوحيد للقيم الافتراضية (Design Tokens).
// الألوان الفعلية تُطبَّق عبر AppColors ويمكن للأدمن تعديلها من شاشة المظهر،
// وهذه القيم تُستخدم قبل وصول إعدادات Firestore وعند عدم وجودها.
// القيم مستخرجة من ملفات الشعار الأصلية (assets/brand/).
abstract class BrandPalette {
  /// العنابي الأساسي: الأزرار الأساسية والعناوين الرائدة والعناصر النشطة
  static const int burgundy = 0xFF801426;

  /// العنابي الداكن: التدرجات والضغط والخلفيات الداكنة
  static const int burgundyDark = 0xFF600D1B;

  /// الذهبي الرملي: التفاصيل والزخارف والحدود
  static const int gold = 0xFFB3A082;

  /// الخلفية العاجية الغالبة
  static const int ivory = 0xFFF8F5EF;

  static const int white = 0xFFFFFFFF;

  /// النصوص الداكنة
  static const int ink = 0xFF292321;

  /// خلفية حقول الإدخال: عاجي أعمق قليلاً من الخلفية
  static const int inputField = 0xFFF2ECE2;

  static const String font = 'IBM Plex Sans Arabic';
}

/// ملفات الهوية البصرية المضمَّنة في التطبيق
abstract class BrandAssets {
  /// الشعار الرئيسي: رمز القدر مع اسم المطعم
  static const String logo = 'assets/brand/logo.png';

  /// رمز القدر وحده (أيقونات وأماكن ضيقة)
  static const String mark = 'assets/brand/logo_mark.png';

  /// الشعار الكتابي العنابي — للخلفيات الفاتحة
  static const String wordmarkBurgundy = 'assets/brand/wordmark_burgundy.png';

  /// الشعار الكتابي الذهبي — للخلفيات العنابية الداكنة
  static const String wordmarkGold = 'assets/brand/wordmark_gold.png';

  /// الشعار الكتابي الأبيض — للخلفيات العنابية الداكنة
  static const String wordmarkWhite = 'assets/brand/wordmark_white.png';

  /// الباترن التراثي: البانرات والفواصل والتذييل
  static const String pattern = 'assets/brand/pattern.png';
}
