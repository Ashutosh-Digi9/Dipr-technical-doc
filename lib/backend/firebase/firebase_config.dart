import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD0LpEjHpwXV2TEszrki1lRgeXms1rNa50",
            authDomain: "diprtest-d577c.firebaseapp.com",
            projectId: "diprtest-d577c",
            storageBucket: "diprtest-d577c.appspot.com",
            messagingSenderId: "109138156221",
            appId: "1:109138156221:web:8182f564fab7a7b7cf75d4"));
  } else {
    await Firebase.initializeApp();
  }
}
