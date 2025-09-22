import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/admin_dashboard.dart';
import 'pages/cadet_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(options: firebaseConfigWeb);
  } else {
    await Firebase.initializeApp();
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NCC App',
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/adminDashboard': (context) => AdminDashboard(),
        '/cadetDashboard': (context) => CadetDashboard(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

const FirebaseOptions firebaseConfigWeb = FirebaseOptions(
  apiKey: "AIzaSyAX_FsjZCln9FUf71ceBwhJCkQKuTlUuYM",
  authDomain: "sample-login-d1129.firebaseapp.com",
  projectId: "sample-login-d1129",
  storageBucket: "sample-login-d1129.firebasestorage.app",
  messagingSenderId: "302356672460",
  appId: "1:302356672460:android:45b632f770f04ee167f769",
  measurementId: null,
);
