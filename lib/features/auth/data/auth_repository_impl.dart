import 'package:forinterview/core/storage/hive_service.dart';
import 'package:forinterview/features/auth/data/models/auth_user_model.dart';
import 'package:forinterview/features/auth/domain/entities/auth_user.dart';
import 'package:forinterview/features/auth/domain/repositories/auth_repository.dart';
import 'package:uuid/uuid.dart';

class AuthException implements Exception {
  final String message;
  final DateTime? lockUntil;

  AuthException(this.message, {this.lockUntil});
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._hiveService);

  static const _usersKey = 'users';
  static const _sessionKey = 'session_user_id';
  static const _rememberKey = 'remember_me';
  static const _failedKey = 'failed_attempts';
  static const _lockKey = 'lock_until';

  final HiveService _hiveService;
  final Uuid _uuid = const Uuid();

  List<AuthUserModel> _loadUsers() {
    final raw = _hiveService.authBox.get(_usersKey, defaultValue: []) as List;
    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .map(AuthUserModel.fromMap)
        .toList();
  }

  Future<void> _saveUsers(List<AuthUserModel> users) async {
    await _hiveService.authBox.put(
      _usersKey,
      users.map((user) => user.toMap()).toList(),
    );
  }

  DateTime? _lockUntil() {
    final value = _hiveService.authBox.get(_lockKey) as String?;
    return value == null ? null : DateTime.tryParse(value);
  }

  bool _isLocked() {
    final lockUntil = _lockUntil();
    return lockUntil != null && lockUntil.isAfter(DateTime.now());
  }

  @override
  Future<AuthUser?> getCurrentUser() async {
    final remember = _hiveService.authBox.get(_rememberKey, defaultValue: false) as bool;
    if (!remember) {
      return null;
    }
    final sessionId = _hiveService.authBox.get(_sessionKey) as String?;
    if (sessionId == null) {
      return null;
    }
    final users = _loadUsers();
    for (final user in users) {
      if (user.id == sessionId) {
        return user;
      }
    }
    // If user not found, clear the invalid session
    await _hiveService.authBox.delete(_sessionKey);
    await _hiveService.authBox.put(_rememberKey, false);
    return null;
  }

  @override
  Future<AuthUser> login({
    required String username,
    required String password,
    required bool rememberMe,
  }) async {
    if (_isLocked()) {
      throw AuthException(
        'Account temporarily locked. Please try again later.',
        lockUntil: _lockUntil(),
      );
    }

    final users = _loadUsers();
    AuthUserModel? user;
    for (final entry in users) {
      if (entry.username.toLowerCase() == username.toLowerCase()) {
        user = entry;
        break;
      }
    }

    if (user == null || user.password != password) {
      final failed = (_hiveService.authBox.get(_failedKey, defaultValue: 0) as int) + 1;
      await _hiveService.authBox.put(_failedKey, failed);
      if (failed >= 3) {
        final lockUntil = DateTime.now().add(const Duration(seconds: 30));
        await _hiveService.authBox.put(_lockKey, lockUntil.toIso8601String());
        throw AuthException('Account locked for 30 seconds due to multiple failed attempts.', lockUntil: lockUntil);
      }
      final attemptsLeft = 3 - failed;
      throw AuthException('Invalid credentials. $attemptsLeft attempts remaining.');
    }

    // Reset failed attempts on successful login
    await _hiveService.authBox.put(_failedKey, 0);
    await _hiveService.authBox.put(_lockKey, null);
    
    // Handle remember me functionality
    await _hiveService.authBox.put(_rememberKey, rememberMe);
    if (rememberMe) {
      await _hiveService.authBox.put(_sessionKey, user.id);
    } else {
      await _hiveService.authBox.delete(_sessionKey);
    }
    
    return user;
  }

  @override
  Future<AuthUser> register({
    required String username,
    required String fullName,
    required String password,
    required DateTime dateOfBirth,
    String? avatarPath,
  }) async {
    // Validate input
    if (username.trim().length < 3) {
      throw AuthException('Username must be at least 3 characters long.');
    }
    if (fullName.trim().isEmpty) {
      throw AuthException('Full name is required.');
    }
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters long.');
    }
    if (dateOfBirth.isAfter(DateTime.now())) {
      throw AuthException('Date of birth cannot be in the future.');
    }
    
    final users = _loadUsers();
    final exists = users.any((user) => user.username.toLowerCase() == username.toLowerCase());
    if (exists) {
      throw AuthException('Username is already taken.');
    }
    
    final user = AuthUserModel(
      id: _uuid.v4(),
      username: username.trim(),
      fullName: fullName.trim(),
      password: password,
      dateOfBirth: dateOfBirth,
      avatarPath: avatarPath,
    );
    users.add(user);
    await _saveUsers(users);
    
    // Auto-login after successful registration
    await _hiveService.authBox.put(_rememberKey, true);
    await _hiveService.authBox.put(_sessionKey, user.id);
    
    return user;
  }

  @override
  Future<void> logout() async {
    await _hiveService.authBox.put(_rememberKey, false);
    await _hiveService.authBox.delete(_sessionKey);
  }

  @override
  Future<AuthUser> updateProfile({
    required String userId,
    required String username,
    required String fullName,
    required DateTime dateOfBirth,
    String? avatarPath,
  }) async {
    // Validate input
    if (username.trim().length < 3) {
      throw AuthException('Username must be at least 3 characters long.');
    }
    if (fullName.trim().isEmpty) {
      throw AuthException('Full name is required.');
    }
    if (dateOfBirth.isAfter(DateTime.now())) {
      throw AuthException('Date of birth cannot be in the future.');
    }
    
    final users = _loadUsers();
    final index = users.indexWhere((user) => user.id == userId);
    if (index == -1) {
      throw AuthException('User not found.');
    }
    
    final usernameExists = users.any((user) => user.username.toLowerCase() == username.toLowerCase() && user.id != userId);
    if (usernameExists) {
      throw AuthException('Username is already taken.');
    }
    
    final updated = users[index].copyWith(
      username: username.trim(),
      fullName: fullName.trim(),
      dateOfBirth: dateOfBirth,
      avatarPath: avatarPath,
    );
    
    users[index] = AuthUserModel(
      id: updated.id,
      username: updated.username,
      fullName: updated.fullName,
      password: updated.password,
      dateOfBirth: updated.dateOfBirth,
      avatarPath: updated.avatarPath,
    );
    
    await _saveUsers(users);
    return users[index];
  }

  @override
  Future<bool> isUsernameAvailable(String username) async {
    final users = _loadUsers();
    return users.every((user) => user.username.toLowerCase() != username.toLowerCase());
  }
}
