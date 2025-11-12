import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../screens/dashboard/dashboard_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({Key? key}) : super(key: key);

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  String displayName = '';

  // 🔥 Google Sign-In for Web (uses Firebase directly)
  Future<void> _signInWithGoogle() async {
    try {
      final GoogleAuthProvider googleProvider = GoogleAuthProvider();
      googleProvider.addScope('email');
      googleProvider.setCustomParameters({'prompt': 'select_account'});

      if (kIsWeb) {
        // On Web, use signInWithPopup()
        await FirebaseAuth.instance.signInWithPopup(googleProvider);
      } else {
        // For mobile, use the normal method
        await FirebaseAuth.instance.signInWithProvider(googleProvider);
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Google Sign-In failed: $e')),
      );
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      } else {
        final userCred = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        await userCred.user?.updateDisplayName(displayName);
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Auth error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In / Register')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.login),
            label: const Text('Sign in with Google'),
            onPressed: _signInWithGoogle,
          ),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(children: [
              if (!isLogin)
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Display name'),
                  onSaved: (v) => displayName = v ?? '',
                ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => v == null || v.isEmpty ? 'Enter email' : null,
                onSaved: (v) => email = v ?? '',
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (v) => v == null || v.length < 6 ? 'Min 6 chars' : null,
                onSaved: (v) => password = v ?? '',
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                child: Text(isLogin ? 'Sign in' : 'Register'),
                onPressed: _submit,
              ),
              TextButton(
                child: Text(isLogin
                    ? 'Create account'
                    : 'Already have account?'),
                onPressed: () => setState(() => isLogin = !isLogin),
              ),
            ]),
          )
        ]),
      ),
    );
  }
}
