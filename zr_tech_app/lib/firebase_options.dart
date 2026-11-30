// Firebase configuration of the original "zr-tech" project (same as the website).
// These values are public client identifiers, not secrets: access is
// controlled by the Realtime Database security rules (database.rules.json).
// ponytail: Android uses the web app id; replace it with a registered Android
// app id, and add iOS, once the zr-tech owner registers the mobile apps.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.android) return web;
    throw UnsupportedError(
      'zr-tech has no Firebase app registered for $defaultTargetPlatform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAskK06JGcVlMO3en4O_dzdSzX9Q8_f16A',
    appId: '1:712586347978:web:20f1c2b7884d8eda92fb33',
    messagingSenderId: '712586347978',
    projectId: 'zr-tech',
    authDomain: 'zr-tech.firebaseapp.com',
    databaseURL: 'https://zr-tech-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'zr-tech.firebasestorage.app',
  );
}
