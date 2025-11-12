
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountModal extends StatefulWidget {
  const AccountModal({Key? key}) : super(key: key);

  @override
  State<AccountModal> createState() => _AccountModalState();
}

class _AccountModalState extends State<AccountModal> {
  final _displayNameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final u = FirebaseAuth.instance.currentUser;
    _displayNameController.text = u?.displayName ?? '';
  }

  Future<void> _updateProfile() async {
    final u = FirebaseAuth.instance.currentUser;
    if (u == null) return;
    try {
      await u.updateDisplayName(_displayNameController.text);
      if (_passwordController.text.isNotEmpty) {
        await u.updatePassword(_passwordController.text); // Note: requires recent login
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated.')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Future<void> _deleteAccount() async {
    final u = FirebaseAuth.instance.currentUser;
    if (u == null) return;
    try {
      await u.delete(); // Note: requires recent login
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error deleting account: $e')));
    }
  }

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final u = FirebaseAuth.instance.currentUser;
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          CircleAvatar(radius: 30, child: Text(u?.displayName?.isNotEmpty == true ? u!.displayName![0] : 'U')),
          const SizedBox(height: 8),
          Text(u?.email ?? 'No email'),
          const SizedBox(height: 8),
          TextField(controller: _displayNameController, decoration: const InputDecoration(labelText: 'Display name')),
          TextField(controller: _passwordController, decoration: const InputDecoration(labelText: 'New password (requires reauth)'), obscureText: true),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            ElevatedButton(onPressed: _updateProfile, child: const Text('Update')),
            ElevatedButton(onPressed: _signOut, child: const Text('Sign out')),
            TextButton(onPressed: _deleteAccount, child: const Text('Delete Account', style: TextStyle(color: Colors.red))),
          ])
        ]),
      ),
    );
  }
}
