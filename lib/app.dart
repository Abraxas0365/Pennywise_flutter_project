
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/landing/landing_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/landing/test.dart';

class PennywiseApp extends StatelessWidget {
  const PennywiseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pennywise',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (!snap.hasData) return const LandingScreen();
          return const DashboardScreen();
        },
      ),
    );
  }
}
