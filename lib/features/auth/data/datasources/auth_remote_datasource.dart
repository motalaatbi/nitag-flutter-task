import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/services/auth_service.dart';
import '../../../../core/utils/result.dart';

abstract class AuthRemoteDataSource {
  Future<Result<User>> login(String email, String password);
  Future<Result<User>> register(String email, String password);
  Future<void> logout();
  Future<bool> isLoggedIn();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthService _authService;

  AuthRemoteDataSourceImpl(this._authService);

  @override
  Future<Result<User>> login(String email, String password) {
    return _authService.login(email, password);
  }

  @override
  Future<Result<User>> register(String email, String password) {
    return _authService.register(email, password);
  }

  @override
  Future<void> logout() {
    return _authService.logout();
  }

  @override
  Future<bool> isLoggedIn() {
    return _authService.isLoggedIn();
  }
}

