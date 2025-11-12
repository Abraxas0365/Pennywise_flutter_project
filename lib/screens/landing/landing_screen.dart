
import 'package:flutter/material.dart';
import '../auth/auth_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({Key? key}) : super(key: key);

  @override
  _LandingScreenState createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
    _scale = Tween(begin: 0.98, end: 1.02).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    _slide = Tween(begin: const Offset(0, 0), end: const Offset(0, -0.02)).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            AnimatedBuilder(
              animation: _ctrl,
              builder: (context, child) {
                return Transform.scale(scale: _scale.value, child: Transform.translate(offset: _slide.value * 50, child: child));
              },
              child: Column(
                children: [
                  Image.asset('assets/images/clown.png', width: 120, height: 120, errorBuilder: (_,__,___) => const SizedBox.shrink()),
                  const SizedBox(height: 12),
                  const Text('Pennywise', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Personal Expense Tracker for Pambayang Dalubhasaan ng Marilao', textAlign: TextAlign.center),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              child: const Text('Get Started'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AuthScreen())),
            ),
          ]),
        ),
      ),
    );
  }
}
