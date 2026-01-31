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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCKxdmE_2821Z8HZIJLCRPivYudMVZ4X_w',
    appId: '1:1045680020227:web:b7dd5ef08debbe9b036736',
    messagingSenderId: '1045680020227',
    projectId: 'dirayah-quran',
    storageBucket: 'dirayah-quran.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAy1WeN9thmGosmD6LPZjMpjGeDjpzFGPM',
    appId: '1:1045680020227:android:9fb01e06601c4f07036736',
    messagingSenderId: '1045680020227',
    projectId: 'dirayah-quran',
    storageBucket: 'dirayah-quran.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
  apiKey: 'AIzaSyDB-vL1hkonOb1cimYpvRwoAxTdWtT9l68',            
  appId: '1:1045680020227:ios:4aae32f469941864036736',         
  messagingSenderId: '1045680020227',                           
  projectId: 'dirayah-quran',                                   
  storageBucket: 'dirayah-quran.firebasestorage.app',          
  iosClientId: '1:1045680020227:ios:4aae32f469941864036736',    
  iosBundleId: 'com.dirayah-quran',                              
);
}
