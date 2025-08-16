import 'package:flutter/material.dart';
import 'pages/login_page.dart'; 
import 'package:http/http.dart' as http;
//import 'pages/signup_page.dart';
import 'pages/register.dart'; 
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:device_preview/device_preview.dart'; // Add this

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    DevicePreview(
      enabled: true, // Set to false to disable
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Task',
      useInheritedMediaQuery: true, // Important for DevicePreview
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: RegisterPage(), // Start app from RegisterPage
    );
  }
}
