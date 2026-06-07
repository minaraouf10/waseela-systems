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
          'DefaultFirebaseOptions are not configured for linux.',
        );
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAMudw1dwNXexccRIrXbZsofPuWGvmWrEE',
    appId: '1:387720867804:web:ff2dbc204a13c251b72919',
    messagingSenderId: '387720867804',
    projectId: 'waseela-systems',
    authDomain: 'waseela-systems.firebaseapp.com',
    storageBucket: 'waseela-systems.firebasestorage.app',
    measurementId: 'G-49NJCFPNCT',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAu7K0nbtcnCeHmf0eYdccr0E1EveUkfgY',
    appId: '1:387720867804:android:092a4b0a14c8f265b72919',
    messagingSenderId: '387720867804',
    projectId: 'waseela-systems',
    storageBucket: 'waseela-systems.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAZ5FqOpi2ah0djN9f4PiUic8Je07XA3UM',
    appId: '1:387720867804:ios:bcbf98cfcb1a324db72919',
    messagingSenderId: '387720867804',
    projectId: 'waseela-systems',
    storageBucket: 'waseela-systems.firebasestorage.app',
    iosBundleId: 'com.example.waseelaSystems',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAZ5FqOpi2ah0djN9f4PiUic8Je07XA3UM',
    appId: '1:387720867804:ios:bcbf98cfcb1a324db72919',
    messagingSenderId: '387720867804',
    projectId: 'waseela-systems',
    storageBucket: 'waseela-systems.firebasestorage.app',
    iosBundleId: 'com.example.waseelaSystems',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAMudw1dwNXexccRIrXbZsofPuWGvmWrEE',
    appId: '1:387720867804:web:ab280d4b84acb0b9b72919',
    messagingSenderId: '387720867804',
    projectId: 'waseela-systems',
    authDomain: 'waseela-systems.firebaseapp.com',
    storageBucket: 'waseela-systems.firebasestorage.app',
    measurementId: 'G-E8PJSDQ33K',
  );
}
