import 'package:flutter_test/flutter_test.dart';
import 'package:restaurant_app/core/config/tenant.dart';

void main() {
  test('المفتاح الحقيقي للموقع الرئيسي وحده، والتجريبي للنسخة التجريبية وحدها', () {
    const live = 'pk_live_x', test = 'pk_test_x';
    expect(Tenant.keyFitsProject(live, 'trahib-d7ba5'), isTrue);
    expect(Tenant.keyFitsProject(test, 'trahib-d7ba5-staging'), isTrue);
    expect(Tenant.keyFitsProject(test, 'trahib-d7ba5'), isFalse);
    expect(Tenant.keyFitsProject(live, 'trahib-d7ba5-staging'), isFalse);
    expect(Tenant.keyFitsProject('', 'trahib-d7ba5'), isFalse);
  });

  test('بلا مفتاح عند البناء لا يظهر الدفع الإلكتروني', () {
    expect(Tenant.onlinePaymentsAvailable, isFalse);
  });
}
