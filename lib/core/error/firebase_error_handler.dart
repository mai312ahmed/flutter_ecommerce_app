import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'exceptions.dart';

class FirebaseErrorHandler {
  FirebaseErrorHandler._();

  static AppException handle(Object e) {
    if (e is OutOfStockException) return e;
    if (e is AppException) return e;

    if (e is FirebaseAuthException) {
      return _handleAuthException(e);
    }
    if (e is FirebaseException) {
      return _handleFirebaseException(e);
    }

    if (e is TimeoutException) {
      return NetworkException(message: 'errors.timeout');
    }

    return ServerException(message: e.toString());
  }

  static AppException _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'wrong-password':
        return AuthException(message: 'errors.auth.wrong_password');
      case 'user-not-found':
        return AuthException(message: 'errors.auth.user_not_found');
      case 'invalid-credential':
        return AuthException(message: 'errors.auth.invalid_credential');
      case 'user-disabled':
        return AuthException(message: 'errors.auth.user_disabled');
      case 'too-many-requests':
        return AuthException(message: 'errors.auth.too_many_requests');
      case 'invalid-email':
        return AuthException(message: 'errors.auth.invalid_email');
      case 'email-already-in-use':
        return AuthException(message: 'errors.auth.email_already_in_use');
      case 'weak-password':
        return AuthException(message: 'errors.auth.weak_password');
      case 'operation-not-allowed':
        return AuthException(message: 'errors.auth.operation_not_allowed');
      case 'requires-recent-login':
        return AuthException(message: 'errors.auth.requires_recent_login');
      case 'wrong-password-reauthentication':
        return AuthException(message: 'errors.auth.wrong_password');
      case 'network-request-failed':
        return NetworkException(message: 'errors.network_error');
      case 'account-exists-with-different-credential':
        return AuthException(
          message: 'errors.auth.account_exists_different_credential',
        );
      case 'credential-already-in-use':
        return AuthException(message: 'errors.auth.credential_already_in_use');
      case 'provider-already-linked':
        return AuthException(message: 'errors.auth.provider_already_linked');
      case 'user-token-expired':
      case 'id-token-expired':
        return AuthException(message: 'errors.auth.session_expired');
      case 'invalid-user-token':
      case 'id-token-revoked':
        return AuthException(message: 'errors.auth.invalid_session');
      default:
        // Use a generic key instead of raw English message from Firebase
        return AuthException(message: 'errors.auth_error');
    }
  }

  static AppException _handleFirebaseException(FirebaseException e) {
    switch (e.code) {
      case 'not-found':
        return ServerException(message: 'errors.firestore.not_found');
      case 'permission-denied':
        return ServerException(message: 'errors.firestore.permission_denied');
      case 'unauthenticated':
        return AuthException(message: 'errors.auth.unauthenticated');
      case 'already-exists':
        return ServerException(message: 'errors.firestore.already_exists');
      case 'unavailable':
        return NetworkException(message: 'errors.network_error');
      case 'deadline-exceeded':
        return NetworkException(message: 'errors.timeout');
      case 'resource-exhausted':
        return NetworkException(message: 'errors.firestore.quota_exceeded');
      case 'failed-precondition':
        return ServerException(message: 'errors.firestore.failed_precondition');
      case 'aborted':
        return ServerException(message: 'errors.firestore.aborted');
      case 'out-of-range':
        return ValidationException(message: 'errors.firestore.out_of_range');
      case 'data-loss':
        return ServerException(message: 'errors.firestore.data_loss');
      case 'internal':
        return ServerException(message: 'errors.server_error');
      case 'unimplemented':
        return ServerException(message: 'errors.firestore.unimplemented');
      default:
        // Use a generic key instead of raw English message from Firebase
        return ServerException(message: 'errors.server_error');
    }
  }
}
