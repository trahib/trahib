import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/brand_palette.dart';

// عناصر هوية مطاعم تراحيب المشتركة بين كل الواجهات. الشعارات تُعرض بنسبها
// الأصلية (BoxFit.contain) ولا يُعاد تلوينها أو رسمها.

/// الشعار الرئيسي (رمز القدر مع الاسم). إن رفع الأدمن شعاراً من شاشة المظهر
/// يُعرض شعاره، وإلا الشعار الرسمي المضمَّن.
class BrandLogo extends StatelessWidget {
  final double height;
  final String? networkUrl;
  const BrandLogo({super.key, this.height = 120, this.networkUrl});

  @override
  Widget build(BuildContext context) {
    final asset = Image.asset(BrandAssets.logo, height: height, fit: BoxFit.contain);
    final url = networkUrl;
    if (url == null || url.isEmpty) return Semantics(label: 'مطاعم تراحيب', image: true, child: asset);
    return Image.network(
      url,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => asset,
    );
  }
}

/// رمز القدر وحده، للأماكن الضيقة
class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) =>
      Image.asset(BrandAssets.mark, width: size, height: size, fit: BoxFit.contain);
}

/// إطار عرض صفحات العميل على الشاشات الواسعة: يحصر المحتوى في عرض مريح
/// بحدين ذهبيين رفيعين، ويُبلغ ما بداخله بالعرض الجديد (MediaQuery) فتُحسب
/// الأعمدة والصور على العرض الفعلي. على الجوال يمرّ المحتوى كما هو.
class BrandWidthFrame extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const BrandWidthFrame({super.key, required this.child, this.maxWidth = 1080});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    if (mq.size.width <= maxWidth + 48) return child;
    return ColoredBox(
      color: AppColors.goldSoft,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.symmetric(
              vertical: BorderSide(color: AppColors.gold.withValues(alpha: 0.3)),
            ),
          ),
          child: SizedBox(
            width: maxWidth,
            child: MediaQuery(
              data: mq.copyWith(size: Size(maxWidth, mq.size.height)),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

enum WordmarkTone {
  /// للخلفيات الفاتحة
  burgundy,

  /// للخلفيات العنابية الداكنة
  gold,

  /// للخلفيات العنابية الداكنة
  white,
}

/// الشعار الكتابي «مطاعم تراحيب» بخطه الأصلي
class BrandWordmark extends StatelessWidget {
  final double height;
  final WordmarkTone tone;
  const BrandWordmark({super.key, this.height = 28, this.tone = WordmarkTone.burgundy});

  @override
  Widget build(BuildContext context) {
    final asset = switch (tone) {
      WordmarkTone.burgundy => BrandAssets.wordmarkBurgundy,
      WordmarkTone.gold => BrandAssets.wordmarkGold,
      WordmarkTone.white => BrandAssets.wordmarkWhite,
    };
    return Semantics(
      label: 'مطاعم تراحيب',
      image: true,
      child: Image.asset(asset, height: height, fit: BoxFit.contain),
    );
  }
}

/// شريط الباترن التراثي. يُستخدم باعتدال: فاصل أو حافة بانر أو تذييل.
class HeritagePattern extends StatelessWidget {
  final double height;
  final double opacity;

  /// تلاشي الأطراف بدل القطع الحاد (للفواصل داخل المحتوى)
  final bool fadeEdges;
  const HeritagePattern({super.key, this.height = 14, this.opacity = 1, this.fadeEdges = false});

  @override
  Widget build(BuildContext context) {
    Widget strip = SizedBox(
      height: height,
      width: double.infinity,
      child: Image.asset(
        BrandAssets.pattern,
        height: height,
        fit: BoxFit.fitHeight,
        repeat: ImageRepeat.repeatX,
        alignment: Alignment.center,
        excludeFromSemantics: true,
      ),
    );
    if (fadeEdges) {
      strip = ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => const LinearGradient(
          colors: [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
          stops: [0, 0.18, 0.82, 1],
        ).createShader(r),
        child: strip,
      );
    }
    return Opacity(opacity: opacity, child: strip);
  }
}

/// فاصل أقسام: باترن خافت متلاشي الأطراف
class BrandDivider extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  const BrandDivider({super.key, this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 24)});

  @override
  Widget build(BuildContext context) => Padding(
        padding: padding,
        child: const HeritagePattern(height: 10, opacity: 0.55, fadeEdges: true),
      );
}

/// بانر الهوية: يظهر حين لا توجد بانرات عروض ولا صورة غلاف
class BrandHero extends StatelessWidget {
  final String title;
  final String subtitle;
  final double height;
  const BrandHero({
    super.key,
    this.title = 'أهلاً وسهلاً بكم',
    this.subtitle = 'أطباق شعبية تُطهى على أصولها',
    this.height = 190,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [AppColors.burgundy, AppColors.burgundyDark],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundyDark.withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // باترن خافت على الحافتين فقط
          const Positioned(top: 10, left: 0, right: 0, child: HeritagePattern(height: 12, opacity: 0.5)),
          const Positioned(bottom: 10, left: 0, right: 0, child: HeritagePattern(height: 12, opacity: 0.5)),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BrandWordmark(height: 44, tone: WordmarkTone.gold),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.goldLight, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// تذييل صفحات العميل: الشعار والروابط المهمة على خلفية عاجية مع الباترن
class BrandFooter extends StatelessWidget {
  const BrandFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final linkStyle = TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w500);
    Widget link(String label, String route) => InkWell(
          onTap: () => context.push(route),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Text(label, style: linkStyle),
          ),
        );

    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        children: [
          const HeritagePattern(height: 14, opacity: 0.8),
          const SizedBox(height: 24),
          const BrandLogo(height: 84),
          const SizedBox(height: 14),
          Text(
            'نكهة البيت السعودي في كل طبق',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              link('الدعم الفني', '/support'),
              link('سياسة الخصوصية', '/legal/privacy_policy'),
              link('الشروط والأحكام', '/legal/terms_conditions'),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '© ${DateTime.now().year} مطاعم تراحيب',
            style: TextStyle(color: AppColors.textHint, fontSize: 11.5),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
