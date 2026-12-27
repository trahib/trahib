// إعداد المطعم الحالي. يُحدَّد عند البناء من tenants/<المطعم>/tenant.json عبر
// --dart-define-from-file، والقيم الافتراضية هنا هي المطعم.
abstract class Tenant {
  static const String id = String.fromEnvironment('TENANT', defaultValue: 'main');

  static const String brandName = String.fromEnvironment('BRAND_NAME', defaultValue: 'مطاعم تراحيب');

  static const String firebaseApiKey =
      String.fromEnvironment('FIREBASE_API_KEY', defaultValue: 'AIzaSyCrDFWhkuLxz1wf6VDJk8DsCx8ExDt7UdY');
  static const String firebaseAppId =
      String.fromEnvironment('FIREBASE_APP_ID', defaultValue: '1:951728616293:web:c60dc7b781260e3b81a78c');
  static const String firebaseSenderId =
      String.fromEnvironment('FIREBASE_SENDER_ID', defaultValue: '951728616293');
  static const String firebaseProjectId =
      String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'trahib-d7ba5');
  static const String firebaseAuthDomain =
      String.fromEnvironment('FIREBASE_AUTH_DOMAIN', defaultValue: 'trahib-d7ba5.firebaseapp.com');
  static const String firebaseStorageBucket =
      String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'trahib-d7ba5.firebasestorage.app');

  static const String imageWorkerUrl =
      String.fromEnvironment('IMAGE_WORKER_URL', defaultValue: 'https://restaurant-images.trahib-sa.workers.dev');

  // خادم الصور (cloudflare/worker.js) يوقّع الرفع ويحذف الصور القديمة. قبل نشره
  // ترفع الإدارة الصور مباشرة إلى Cloudinary بإعداد رفع غير موقّع (upload preset)
  static bool get imageWorkerConfigured =>
      imageWorkerUrl.isNotEmpty && !imageWorkerUrl.contains('YOUR-');

  // اسم حساب Cloudinary (Cloud name) واسم إعداد الرفع غير الموقّع فيه
  static const String cloudinaryCloudName =
      String.fromEnvironment('CLOUDINARY_CLOUD_NAME', defaultValue: '');
  static const String cloudinaryUploadPreset =
      String.fromEnvironment('CLOUDINARY_UPLOAD_PRESET', defaultValue: 'trahib_menu');

  // لغة تصميم موقع العميل: soft (المطعم) أو modern (حديث أنيق، راجع k_design.dart)
  static const String design = String.fromEnvironment('DESIGN', defaultValue: 'soft');

  // المفتاح العام لميسر، مقيّد بإنشاء الدفعات، ويُمرَّر عند البناء من مخزن GitHub. فارغ: لا يظهر
  // الدفع الإلكتروني. التجريبي لمشروع -staging وحده والحقيقي لغيره، فلا يختلط الوضعان.
  static const String moyasarPublishableKey = String.fromEnvironment('MOYASAR_PUBLISHABLE_KEY');
  static bool get onlinePaymentsAvailable => keyFitsProject(moyasarPublishableKey, firebaseProjectId);

  static bool keyFitsProject(String key, String projectId) =>
      key.startsWith(projectId.endsWith('-staging') ? 'pk_test_' : 'pk_live_');

  // ميزات خاصة بمطعم دون الآخر، مفصولة بفواصل في FEATURES
  static const String _features = String.fromEnvironment('FEATURES');
  static bool has(String feature) => _features.split(',').map((f) => f.trim()).contains(feature);
}
