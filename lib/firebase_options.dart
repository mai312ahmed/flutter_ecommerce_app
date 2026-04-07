// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDXuMZZ-bWq4XVv5lqJ65ZddPoteQrHyak',
    appId: '1:801799006385:web:7f178ed858b8e74c0e5a90',
    messagingSenderId: '801799006385',
    projectId: 'flutter-ecom-mai-2026',
    authDomain: 'flutter-ecom-mai-2026.firebaseapp.com',
    storageBucket: 'flutter-ecom-mai-2026.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDLCsb46z6UcMACC5gAGfVdt6MyEV1Cwuc',
    appId: '1:801799006385:android:2810e9385ff9a6240e5a90',
    messagingSenderId: '801799006385',
    projectId: 'flutter-ecom-mai-2026',
    storageBucket: 'flutter-ecom-mai-2026.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAdEIb0XlxxczmNTKDIH6iWMnxlPhU07qc',
    appId: '1:801799006385:ios:280e4bc6e80e715e0e5a90',
    messagingSenderId: '801799006385',
    projectId: 'flutter-ecom-mai-2026',
    storageBucket: 'flutter-ecom-mai-2026.firebasestorage.app',
    iosBundleId: 'com.example.flutterEcommerceApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAdEIb0XlxxczmNTKDIH6iWMnxlPhU07qc',
    appId: '1:801799006385:ios:280e4bc6e80e715e0e5a90',
    messagingSenderId: '801799006385',
    projectId: 'flutter-ecom-mai-2026',
    storageBucket: 'flutter-ecom-mai-2026.firebasestorage.app',
    iosBundleId: 'com.example.flutterEcommerceApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDXuMZZ-bWq4XVv5lqJ65ZddPoteQrHyak',
    appId: '1:801799006385:web:2180af8995cdbcc30e5a90',
    messagingSenderId: '801799006385',
    projectId: 'flutter-ecom-mai-2026',
    authDomain: 'flutter-ecom-mai-2026.firebaseapp.com',
    storageBucket: 'flutter-ecom-mai-2026.firebasestorage.app',
  );

}
