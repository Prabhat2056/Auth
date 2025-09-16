import 'package:authentication/firebase_options.dart';

import 'package:authentication/wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  // Ensure that Flutter is initialized before running the app
await Firebase.initializeApp();
    DefaultFirebaseOptions.currentPlatform;
    runApp(const MyApp());
}
// void main() {
//   runApp(const MyApp());
// }


  


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase Auth Demo',
      theme: ThemeData.dark(),
        
      home: Wrapper(),
    );
  }
}
