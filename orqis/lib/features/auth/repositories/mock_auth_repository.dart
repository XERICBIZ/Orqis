import 'package:orqis/core/errors/failures.dart';
import 'package:orqis/core/errors/result.dart';
import 'package:orqis/features/auth/models/auth_user.dart';
import 'package:orqis/features/auth/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  AuthUser? _currentUser = AuthUser.defaultUser();
  final bool simulateDelay;

  MockAuthRepository({this.simulateDelay = false});

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  bool get isAuthenticated => _currentUser != null;

  @override
  Future<Result<AuthUser>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (simulateDelay) {
      await Future.delayed(const Duration(milliseconds: 400));
    }

    if (email.trim().isEmpty) {
      return const Error(ValidationFailure('Email or User ID is required.'));
    }
    if (password.trim().isEmpty) {
      return const Error(ValidationFailure('Password is required.'));
    }

    _currentUser = AuthUser(
      id: 'USR-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      name: email.contains('@') ? email.split('@').first : email,
      email: email.trim(),
      isDemo: true,
      createdAt: DateTime.now(),
    );

    return Success(_currentUser!);
  }

  @override
  Future<Result<AuthUser>> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    if (simulateDelay) {
      await Future.delayed(const Duration(milliseconds: 400));
    }

    if (name.trim().isEmpty) {
      return const Error(ValidationFailure('Full Name is required.'));
    }
    if (email.trim().isEmpty) {
      return const Error(ValidationFailure('Email or User ID is required.'));
    }
    if (password.length < 6) {
      return const Error(ValidationFailure('Password must be at least 6 characters.'));
    }

    _currentUser = AuthUser(
      id: 'USR-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      name: name.trim(),
      email: email.trim(),
      isDemo: true,
      createdAt: DateTime.now(),
    );

    return Success(_currentUser!);
  }

  @override
  Future<Result<AuthUser>> signInWithGoogle() async {
    if (simulateDelay) {
      await Future.delayed(const Duration(milliseconds: 300));
    }

    _currentUser = AuthUser(
      id: 'USR-GOOGLE-928',
      name: 'Alex Sharma',
      email: 'alex.sharma@example.com',
      isDemo: true,
      createdAt: DateTime.now(),
    );

    return Success(_currentUser!);
  }

  @override
  Future<Result<void>> signOut() async {
    if (simulateDelay) {
      await Future.delayed(const Duration(milliseconds: 200));
    }
    _currentUser = null;
    return const Success(null);
  }
}
