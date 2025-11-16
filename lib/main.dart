import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_queue/features/0_splash/splash_screen.dart';

void main() async {
  // Pastikan binding Flutter siap
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Firebase
  await Firebase.initializeApp(
    
    options: FirebaseOptions(
      apiKey: "AIzaSyD6CVpbBHFzGWfNI02Elgh0pJV2FRIMvp0", 
      authDomain: "smartqueue-5248a.firebaseapp.com",
      projectId: "smartqueue-5248a",
      storageBucket: "smartqueue-5248a.firebasestorage.app",
      messagingSenderId: "1090040714635",
      appId: "1:1090040714635:web:1cff01c54d3ce9949d0b8e",
      databaseURL:"https://smartqueue-5248a-default-rtdb.firebaseio.com/",
    )   
  );
  
  // Bungkus seluruh aplikasi dengan ProviderScope untuk Riverpod
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Queue',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Layar pertama yang dibuka adalah SplashScreen
      home: SplashScreen(),
    );
  }
}