import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:urban_company/screens/Splash & Onboarding/Splash_Screen.dart';
import 'package:get/get.dart';

import 'firebase_options.dart';
import 'screens/Sign In Sign Up/AuthController.dart';
import 'screens/Sign In Sign Up/Sign In/SignIn_Screen.dart';
import 'screens/DashBoard/DashBoard_Screen.dart';


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final currentApp = Firebase.app();

  print("Connected to Firebase Project:");
  print("PROJECT NAME: ${currentApp.name}");
  print("PROJECT ID:   ${currentApp.options.projectId}");
  print("APP ID:       ${currentApp.options.appId}");
  Get.put(AuthController());
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:  Splash_Screen(),
     /* getPages: [
        GetPage(name: '/signin', page: () => SignIn_Screen()),
        GetPage(name: '/daflutter clean
flutter pub getshboard', page: () => DashBoard_Screen()),
      ],*/
    );
  }
}
