import 'package:flutter_test/flutter_test.dart';
import 'package:restaurant_app/core/config/tenant.dart';

void main() {
  test('المفتاح الحقيقي للموقع الرئيسي وحده، والتجريبي للنسخة التجريبية وحدها', () {
    const live = 'pk_live_x', test = 'pk_test_x';
    expect(Tenant.keyFitsProject(live, 'your-firebase-project'), isTrue);
    expect(Tenant.keyFitsProject(test, 'your-firebase-project-staging'), isTrue);
    expect(Tenant.keyFitsProject(test, 'your-firebase-project'), isFalse);
    expect(Tenant.keyFitsProject(live, 'your-firebase-project-staging'), isFalse);
    expect(Tenant.keyFitsProject('', 'your-firebase-project'), isFalse);
  });

  test('بلا مفتاح عند البناء لا يظهر الدفع الإلكتروني', () {
    expect(Tenant.onlinePaymentsAvailable, isFalse);
  });
}
