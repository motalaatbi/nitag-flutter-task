import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<UserEntity>> login(String email, String password) async {
    final result = await _remoteDataSource.login(email, password);
    if (result is Success<User>) {
      return Success(
        UserModel.fromFirebaseUser(
          result.data.uid,
          result.data.email ?? '',
        ),
      );
    } else {
      return Error((result as Error<User>).failure);
    }
  }

  @override
  Future<Result<UserEntity>> register(String email, String password) async {
    final result = await _remoteDataSource.register(email, password);
    if (result is Success<User>) {
      return Success(
        UserModel.fromFirebaseUser(
          result.data.uid,
          result.data.email ?? '',
        ),
      );
    } else {
      return Error((result as Error<User>).failure);
    }
  }

  @override
  Future<void> logout() {
    return _remoteDataSource.logout();
  }

  @override
  Future<bool> isLoggedIn() {
    return _remoteDataSource.isLoggedIn();
  }
}

