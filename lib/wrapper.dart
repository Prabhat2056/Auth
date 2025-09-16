// import 'package:authentication/homepage.dart';
// import 'package:authentication/login.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class Wrapper extends StatefulWidget {
//   const Wrapper({super.key});

//   @override
//   State<Wrapper> createState() => _WrapperState();
// }

// class _WrapperState extends State<Wrapper> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: StreamBuilder(
//         stream: FirebaseAuth.instance.authStateChanges(), 
//         builder: (context, snapshot) {
//           if (snapshot.hasData){
//             return Homepage();
//           }else{
//             return Login();
//           }
//         }
//       )
//     );
//   }
// }


import 'package:authentication/homepage.dart';
import 'package:authentication/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Auth error: ${snapshot.error}'));
          }
          final user = snapshot.data;
          return user != null ? const HomePage() : const LoginPage();
        },
      ),
    );
  }
}
