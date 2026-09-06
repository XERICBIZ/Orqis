import 'package:flutter_test/flutter_test.dart';
import 'package:orqis/core/errors/failures.dart';
import 'package:orqis/core/errors/result.dart';
import 'package:orqis/features/auth/repositories/mock_auth_repository.dart';

void main() {
  group('MockAuthRepository Tests', () {
    late MockAuthRepository repo;

    setUp(() {
      repo = MockAuthRepository(simulateDelay: false);
    });

    test('initial state has default currentUser', () {
      expect(repo.currentUser, isNotNull);
      expect(repo.isAuthenticated, isTrue);
    });

    test('signInWithEmail fails on empty email', () async {
      final result = await repo.signInWithEmail(email: '', password: 'password123');
      expect(result, isA<Error>());
      result.fold(
        (failure) => expect(failure, isA<ValidationFailure>()),
        (user) => fail('Should not succeed'),
      );
    });

    test('signInWithEmail succeeds on valid credentials', () async {
      final result = await repo.signInWithEmail(
        email: 'test@orqis.ai',
        password: 'password123',
      );
      expect(result, isA<Success>());
      result.fold(
        (failure) => fail('Should succeed'),
        (user) {
          expect(user.email, 'test@orqis.ai');
          expect(user.name, 'test');
        },
      );
    });

    test('createAccount validates name, email, and password length', () async {
      final resultShortPass = await repo.createAccount(
        name: 'Elena',
        email: 'elena@orqis.ai',
        password: '123',
      );
      expect(resultShortPass, isA<Error>());

      final resultSuccess = await repo.createAccount(
        name: 'Elena Rostova',
        email: 'elena@orqis.ai',
        password: 'securepassword',
      );
      expect(resultSuccess, isA<Success>());
    });

    test('signInWithGoogle succeeds with demo profile', () async {
      final result = await repo.signInWithGoogle();
      expect(result, isA<Success>());
      expect(repo.currentUser?.name, 'Alex Sharma');
    });

    test('signOut clears user session', () async {
      await repo.signOut();
      expect(repo.currentUser, isNull);
      expect(repo.isAuthenticated, isFalse);
    });
  });
}
