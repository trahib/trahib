import 'package:flutter_test/flutter_test.dart';
import 'package:restaurant_app/core/models/user_model.dart';

// D-032: الشرط نفسه في الخادم (staffName) والمطبخ (isRealName)
void main() {
  test('الاسم الحقيقي حرفان فأكثر وليس رقماً', () {
    for (final ok in ['خالد', 'خالد العتيبي', 'Ali', 'أبو 3']) {
      expect(UserModel.isRealName(ok), isTrue, reason: ok);
    }
    for (final bad in ['', ' ', 'خ', '0551234567', '+966 55 123', '٠٥٥١٢٣', '(055) 123-4']) {
      expect(UserModel.isRealName(bad), isFalse, reason: bad);
    }
  });
}
