import 'package:firebase_auth/firebase_auth.dart';

import '../errors/failures.dart';
import '../managers/shared_preferences_manager.dart';
import '../utils/logger.dart';
import '../utils/result.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth;

  AuthService({FirebaseAuth? firebaseAuth}) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Future<Result<User>> login(String email, String password) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        await _saveAuthData(credential.user!.uid, credential.user!.email ?? '');
        return Success(credential.user!);
      }
      return const Error(AuthFailure('Login failed'));
    } on FirebaseAuthException catch (e, stackTrace) {
      AppLogger.error('Firebase Auth Exception during login', e, stackTrace);
      return Error(AuthFailure(e.message ?? 'Authentication failed'));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error during login', e, stackTrace);
      return const Error(AuthFailure('An unexpected error occurred'));
    }
  }

  Future<Result<User>> register(String email, String password) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        await _saveAuthData(credential.user!.uid, credential.user!.email ?? '');
        return Success(credential.user!);
      }
      return const Error(AuthFailure('Registration failed'));
    } on FirebaseAuthException catch (e, stackTrace) {
      AppLogger.error('Firebase Auth Exception during registration', e, stackTrace);
      return Error(AuthFailure(e.message ?? 'Registration failed'));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error during registration', e, stackTrace);
      return const Error(AuthFailure('An unexpected error occurred'));
    }
  }

  Future<void> logout() async {
    await _firebaseAuth.signOut();
    await SharedPreferencesManager.clearAuthData();
  }

  Future<bool> isLoggedIn() async {
    final isLoggedIn = SharedPreferencesManager.getIsLoggedIn();
    final hasCurrentUser = _firebaseAuth.currentUser != null;
    AppLogger.debug(
      'Checking login status: isLoggedIn=$isLoggedIn, hasCurrentUser=$hasCurrentUser',
    );
    return isLoggedIn && hasCurrentUser;
  }

  Future<void> _saveAuthData(String userId, String email) async {
    await SharedPreferencesManager.setUserId(userId);
    await SharedPreferencesManager.setEmail(email);
    await SharedPreferencesManager.setIsLoggedIn(true);
  }
}
