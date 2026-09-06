import 'package:orqis/core/errors/result.dart';
import 'package:orqis/features/auth/models/auth_user.dart';

abstract class AuthRepository {
  Future<Result<AuthUser>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> createAccount({
    required String name,
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> signInWithGoogle();

  Future<Result<void>> signOut();

  AuthUser? get currentUser;
  bool get isAuthenticated;
}
