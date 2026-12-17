import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...flutter pub add firebase_core
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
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
    apiKey: 'AIzaSyDMvPCAuBW1loHKEi5OJgSDCMLn-hQZi1g',
    appId: '1:42628532615:web:fe994459920a05cc4cab22',
    messagingSenderId: '42628532615',
    projectId: 'loginsignup-5e6e4',
    authDomain: 'loginsignup-5e6e4.firebaseapp.com',
    storageBucket: 'loginsignup-5e6e4.firebasestorage.app',
    measurementId: 'G-P7DMHL5QFE',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyACCkrWT39joaY92M6jVGq8Q7bZDDojd-Y',
    appId: '1:42628532615:android:00076804f8c85fd24cab22',
    messagingSenderId: '42628532615',
    projectId: 'loginsignup-5e6e4',
    storageBucket: 'loginsignup-5e6e4.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDYsKQ7yJqHzVDd9ml8_TPYHXCuTxQ8V2U',
    appId: '1:42628532615:ios:9a08668523df42a44cab22',
    messagingSenderId: '42628532615',
    projectId: 'loginsignup-5e6e4',
    storageBucket: 'loginsignup-5e6e4.firebasestorage.app',
    iosBundleId: 'com.example.app1',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDYsKQ7yJqHzVDd9ml8_TPYHXCuTxQ8V2U',
    appId: '1:42628532615:ios:9a08668523df42a44cab22',
    messagingSenderId: '42628532615',
    projectId: 'loginsignup-5e6e4',
    storageBucket: 'loginsignup-5e6e4.firebasestorage.app',
    iosBundleId: 'com.example.app1',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDMvPCAuBW1loHKEi5OJgSDCMLn-hQZi1g',
    appId: '1:42628532615:web:81dfe611059049764cab22',
    messagingSenderId: '42628532615',
    projectId: 'loginsignup-5e6e4',
    authDomain: 'loginsignup-5e6e4.firebaseapp.com',
    storageBucket: 'loginsignup-5e6e4.firebasestorage.app',
    measurementId: 'G-PXBTKDHGSM',
  );
}
