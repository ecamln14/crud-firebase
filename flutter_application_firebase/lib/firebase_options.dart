// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show
FirebaseOptions;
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
apiKey: 'AIzaSyBViJGnMqYjbnyYBd9zWXmqO40HQkp0shQ',
appId: '1:757036129626:android:ca4edad5b823d11b9ba763',
messagingSenderId: '757036129626',
projectId: 'mahasiswacrudfirebase-4333e',
authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
storageBucket: 'mahasiswacrudfirebase-4333e.firebasestorage.app',
measurementId: 'YOUR_MEASUREMENT_ID',
);
static const FirebaseOptions android = FirebaseOptions(
apiKey: 'AIzaSyBViJGnMqYjbnyYBd9zWXmqO40HQkp0shQ',
appId: '1:757036129626:android:ca4edad5b823d11b9ba763',
messagingSenderId: '757036129626',
projectId: 'mahasiswacrudfirebase-4333e',
storageBucket: 'mahasiswacrudfirebase-4333e.firebasestorage.app',
);
static const FirebaseOptions ios = FirebaseOptions(
apiKey: 'YOUR_IOS_API_KEY',
appId: 'YOUR_IOS_APP_ID',
messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
projectId: 'YOUR_PROJECT_ID',
storageBucket: 'YOUR_PROJECT_ID.appspot.com',
iosClientId: 'YOUR_IOS_CLIENT_ID',
iosBundleId: 'com.example.mahasiswaCrudFirebase',
);
}