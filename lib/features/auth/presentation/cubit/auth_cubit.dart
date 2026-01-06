import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _logoutUseCase = logoutUseCase,
        super(AuthInitial()) {
    AppLogger.debug('AuthCubit initialized');
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    final result = await _loginUseCase(email, password);
    if (result is Success<UserEntity>) {
      emit(AuthSuccess(result.data));
    } else {
      final errorMessage = (result as Error<UserEntity>).failure.message;
      AppLogger.error('AuthCubit: Login failed - $errorMessage');
      emit(AuthError(errorMessage));
    }
  }

  Future<void> register(String email, String password) async {
    emit(AuthLoading());
    final result = await _registerUseCase(email, password);
    if (result is Success<UserEntity>) {
      emit(AuthSuccess(result.data));
    } else {
      final errorMessage = (result as Error<UserEntity>).failure.message;
      AppLogger.error('AuthCubit: Registration failed - $errorMessage');
      emit(AuthError(errorMessage));
    }
  }

  Future<void> logout() async {
    await _logoutUseCase();
    emit(AuthInitial());
  }
}

