import 'package:forinterview/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser?> getCurrentUser();
  Future<AuthUser> login({
    required String username,
    required String password,
    required bool rememberMe,
  });
  Future<AuthUser> register({
    required String username,
    required String fullName,
    required String password,
    required DateTime dateOfBirth,
    String? avatarPath,
  });
  Future<void> logout();
  Future<AuthUser> updateProfile({
    required String userId,
    required String username,
    required String fullName,
    required DateTime dateOfBirth,
    String? avatarPath,
  });
  Future<bool> isUsernameAvailable(String username);
}
