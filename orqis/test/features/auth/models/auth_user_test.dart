import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/features/auth/models/auth_user.dart';

void main() {
  group('AuthUser Model Tests', () {
    test('defaultUser provides standard demo profile', () {
      final user = AuthUser.defaultUser();
      expect(user.id, 'USR-98241');
      expect(user.name, 'Alex Sharma');
      expect(user.email, 'alex.sharma@example.com');
      expect(user.isDemo, isTrue);
    });

    test('copyWith updates fields correctly', () {
      final user = AuthUser.defaultUser();
      final updated = user.copyWith(name: 'Elena Rostova', email: 'elena@orqis.ai');

      expect(updated.name, 'Elena Rostova');
      expect(updated.email, 'elena@orqis.ai');
      expect(updated.id, user.id);
    });

    test('equality and hashCode work as expected', () {
      final user1 = AuthUser(
        id: '123',
        name: 'Alex',
        email: 'alex@test.com',
        createdAt: DateTime(2025, 1, 1),
      );
      final user2 = AuthUser(
        id: '123',
        name: 'Alex',
        email: 'alex@test.com',
        createdAt: DateTime(2025, 1, 1),
      );

      expect(user1, equals(user2));
      expect(user1.hashCode, equals(user2.hashCode));
    });
  });
}
