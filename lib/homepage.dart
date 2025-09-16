// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class Homepage extends StatefulWidget {
//   const Homepage({super.key});

//   @override
//   State<Homepage> createState() => _HomePageState();
// }

// class _HomePageState extends State<Homepage> {

//   final user= FirebaseAuth.instance.currentUser;

//   signout() async{
//     await FirebaseAuth.instance.signOut();
//     // Optionally, navigate to the login page after signing out
//     //Navigator.pushReplacementNamed(context, '/login');

//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Home Page'),
//       ),
//       //   body: Center(
//       //     child: Text('${user!.email}'),
//       //   ),
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: (()=> signout()),
//       //   child: const Icon(Icons.login_rounded),
//       // ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Welcome, ${user?.email ?? 'Guest'}!', style: TextStyle(fontSize: 24)),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: signout,
//               child: const Text('Sign Out'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = FirebaseAuth.instance.currentUser?.email ?? 'Unknown';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => FirebaseAuth.instance.signOut(),
          ),
        ],
      ),
      body: Center(child: Text('Signed in as $email')),
    );
  }
}
