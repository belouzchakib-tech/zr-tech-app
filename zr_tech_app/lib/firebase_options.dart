// Firebase configuration for the "zr-technologie" project.
// These values are public client identifiers, not secrets: access is
// controlled by the Realtime Database security rules (database.rules.json).
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for $defaultTargetPlatform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBgjRKLxIr531SspRvebDSETldtJi2D_lA',
    appId: '1:516077625507:web:51a816d9d10f29d7579f16',
    messagingSenderId: '516077625507',
    projectId: 'zr-technologie',
    authDomain: 'zr-technologie.firebaseapp.com',
    databaseURL: 'https://zr-technologie-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'zr-technologie.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDi92ypkCUkP_MCg-6VHbsoKD5nkxjecjI',
    appId: '1:516077625507:android:98d5708896661e64579f16',
    messagingSenderId: '516077625507',
    projectId: 'zr-technologie',
    databaseURL: 'https://zr-technologie-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'zr-technologie.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBud6oXA0r1Cpc_2UwMayB95Eiu9nWZ0TU',
    appId: '1:516077625507:ios:b41cc235e00e9171579f16',
    messagingSenderId: '516077625507',
    projectId: 'zr-technologie',
    databaseURL: 'https://zr-technologie-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'zr-technologie.firebasestorage.app',
    iosBundleId: 'com.zrtech.zrTechApp',
  );
}
