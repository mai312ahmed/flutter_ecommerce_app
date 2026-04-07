import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce_app/core/error/firebase_error_handler.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart' as entity;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'auth_remote_data_source.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthFirebaseDataSource implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FirebaseFirestore _firestore;

  AuthFirebaseDataSource({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
    FirebaseFirestore? firestore,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn(),
       _firestore = firestore ?? FirebaseFirestore.instance;

  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  @override
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential result = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      final User? user = result.user;
      if (user == null) {
        throw AuthException(message: 'errors.auth.user_not_found');
      }

      final token = await user.getIdToken();
      UserModel userModel;
      final userDoc = await _firestore.collection('users').doc(user.uid).get();

      if (userDoc.exists) {
        userModel = UserModel.fromJson(userDoc.data() ?? {});
      } else {
        userModel = UserModel(
          id: user.uid,
          name: user.displayName ?? 'User',
          email: user.email ?? email,
          phoneNumber: user.phoneNumber,
          provider: entity.AuthProvider.email,
          createdAt: user.metadata.creationTime ?? DateTime.now(),
        );
        await _syncUserToFirestore(userModel);
      }

      return AuthResponseModel(
        user: userModel,
        token: token ?? '',
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      );
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  Future<void> _syncUserToFirestore(UserModel user) async {
    await _firestore
        .collection('users')
        .doc(user.id)
        .set(user.toJson(), SetOptions(merge: true));
  }

  @override
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential result = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);
      final User? user = result.user;
      if (user == null) {
        throw AuthException(message: 'errors.server_error');
      }

      await user.updateDisplayName(name);

      final userModel = UserModel(
        id: user.uid,
        name: name,
        email: user.email ?? email,
        phoneNumber: user.phoneNumber,
        provider: entity.AuthProvider.email,
        createdAt: DateTime.now(),
      );

      await _syncUserToFirestore(userModel);

      final token = await user.getIdToken();
      return AuthResponseModel(
        user: userModel,
        token: token ?? '',
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      );
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<AuthResponseModel> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw AuthException(message: 'errors.auth.sign_in_cancelled');
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _firebaseAuth
          .signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user == null) {
        throw AuthException(message: 'errors.server_error');
      }

      final userModel = UserModel(
        id: user.uid,
        name: user.displayName ?? googleUser.displayName ?? 'User',
        email: user.email ?? googleUser.email,
        phoneNumber: user.phoneNumber,
        avatar: user.photoURL ?? googleUser.photoUrl,
        provider: entity.AuthProvider.google,
        createdAt: DateTime.now(),
      );

      await _syncUserToFirestore(userModel);

      final token = await user.getIdToken();
      return AuthResponseModel(
        user: userModel,
        token: token ?? '',
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      );
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<AuthResponseModel> signInWithApple() async {
    try {
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      final OAuthCredential credential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
        rawNonce: rawNonce,
      );

      final UserCredential userCredential = await _firebaseAuth
          .signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user == null) {
        throw AuthException(message: 'errors.server_error');
      }

      if (appleCredential.givenName != null) {
        await user.updateDisplayName(
          '${appleCredential.givenName} ${appleCredential.familyName ?? ''}',
        );
      }

      final userModel = UserModel(
        id: user.uid,
        name:
            user.displayName ??
            '${appleCredential.givenName ?? 'Apple'} ${appleCredential.familyName ?? 'User'}'.trim(),
        email: user.email ?? appleCredential.email ?? 'apple_user@email.com',
        phoneNumber: user.phoneNumber,
        avatar: user.photoURL,
        provider: entity.AuthProvider.apple,
        createdAt: DateTime.now(),
      );

      await _syncUserToFirestore(userModel);

      final token = await user.getIdToken();
      return AuthResponseModel(
        user: userModel,
        token: token ?? '',
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      );
    } catch (e) {
      if (e is SignInWithAppleAuthorizationException) {
        throw AuthException(message: 'errors.auth.sign_in_cancelled');
      }
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
      await _firebaseAuth.signOut();
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        final doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          return UserModel.fromJson(doc.data()!);
        }
        return UserModel(
          id: user.uid,
          name: user.displayName ?? 'User',
          email: user.email ?? '',
          phoneNumber: user.phoneNumber,
          avatar: user.photoURL,
          provider: entity.AuthProvider.email,
          createdAt: user.metadata.creationTime ?? DateTime.now(),
        );
      }
      throw AuthException(message: 'errors.auth.unauthenticated');
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Future<String?> getStoredToken() async {
    return await _firebaseAuth.currentUser?.getIdToken();
  }

  @override
  Future<bool> validateToken() async {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Future<UserModel> updateProfile({
    String? name,
    String? phoneNumber,
    String? email,
    String? avatar,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw AuthException(message: 'errors.auth.unauthenticated');
      }

      if (name != null) {
        await user.updateDisplayName(name);
      }

      if (email != null && email != user.email) {
        await user.verifyBeforeUpdateEmail(email);
      }

      if (avatar != null) {
        await user.updatePhotoURL(avatar);
      }

      await user.reload();
      final updatedUser = _firebaseAuth.currentUser!;

      final userModel = UserModel(
        id: updatedUser.uid,
        name: updatedUser.displayName ?? 'User',
        email: updatedUser.email ?? '',
        phoneNumber: phoneNumber ?? updatedUser.phoneNumber,
        avatar: updatedUser.photoURL,
        provider: entity.AuthProvider.email,
        createdAt: updatedUser.metadata.creationTime ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _syncUserToFirestore(userModel);

      return userModel;
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw AuthException(message: 'errors.auth.unauthenticated');
      }

      final email = user.email;
      if (email != null) {
        final credential = EmailAuthProvider.credential(
          email: email,
          password: oldPassword,
        );
        await user.reauthenticateWithCredential(credential);
        await user.updatePassword(newPassword);
        return;
      }
      throw AuthException(message: 'errors.auth.user_not_found');
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw FirebaseErrorHandler.handle(e);
    }
  }

  @override
  Future<void> updateFcmToken(String? token) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null && token != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'fcmToken': token,
          'lastUpdated': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
    } catch (_) {}
  }

  @override
  Future<void> clearFcmToken() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'fcmToken': FieldValue.delete(),
        });
      }
    } catch (_) {}
  }
}
