import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions hanya tersedia untuk Android dan Web.',
        );
    }
  }

  // Nilai dari android/app/google-services.json.
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBnbTU_-rEO_Hi0hFrRFwdZAMZB3EMV6oM',
    appId: '1:1026781845354:android:50609818c515bc9c1e7713',
    messagingSenderId: '1026781845354',
    projectId: 'bakulkandang-3840c',
    storageBucket: 'bakulkandang-3840c.firebasestorage.app',
  );

  // App Web belum terdaftar di Firebase Console, jadi appId memakai ID Android.
  // Ganti dengan hasil `flutterfire configure` setelah Web app dibuat.
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBnbTU_-rEO_Hi0hFrRFwdZAMZB3EMV6oM',
    appId: '1:1026781845354:android:50609818c515bc9c1e7713',
    messagingSenderId: '1026781845354',
    projectId: 'bakulkandang-3840c',
    authDomain: 'bakulkandang-3840c.firebaseapp.com',
    storageBucket: 'bakulkandang-3840c.firebasestorage.app',
  );
}
