// // import 'package:flutter/material.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:flutter_task1/src/screen/home_screen.dart';
// // import 'package:flutter_task1/src/screen/login_screen.dart';


// // class AuthWrapper extends StatelessWidget {
// //   const AuthWrapper({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return StreamBuilder<User?>(
// //       stream: FirebaseAuth.instance.authStateChanges(),
// //       builder: (context, snapshot) {
// //         if (snapshot.connectionState == ConnectionState.waiting) {
// //           return const Scaffold(
// //             body: Center(child: CircularProgressIndicator()),
// //           );
// //         }
// //         final user = snapshot.data;
// //         if (user == null) return const LoginScreen();
// //         return const HomeScreen();
// //       },
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_task1/src/screen/home_screen.dart';
// import 'package:flutter_task1/src/screen/login_screen.dart';

// class AuthWrapper extends StatefulWidget {
//   const AuthWrapper({super.key});

//   @override
//   State<AuthWrapper> createState() => _AuthWrapperState();
// }

// class _AuthWrapperState extends State<AuthWrapper> {
//   bool _isDarkMode = false;

//   void _toggleTheme(bool value) {
//     setState(() {
//       _isDarkMode = value;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Scaffold(
//             body: Center(child: CircularProgressIndicator()),
//           );
//         }

//         final user = snapshot.data;
//         if (user == null) return const LoginScreen();

//         return HomeScreen(
//           onToggleTheme: _toggleTheme,
//           isDarkMode: _isDarkMode,
//         );
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_task1/src/screen/home_screen.dart';
import 'package:flutter_task1/src/screen/login_screen.dart';

class AuthWrapper extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) onToggleTheme;

  const AuthWrapper({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user == null) return const LoginScreen();

        return HomeScreen(
          isDarkMode: isDarkMode,
          onToggleTheme: onToggleTheme,
        );
      },
    );
  }
}
