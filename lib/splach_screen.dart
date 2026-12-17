import 'dart:async';

import 'package:flutter/material.dart';
import 'package:practice_screen_app/login.dart';

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SplachScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LogIn()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFF3951),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/icons/undraw_floating_re_xtcj 1.png'),
            const SizedBox(height: 16),
            Image.asset('assets/icons/Travello_icon.png'),
          ],
        ),
      ),
    );
  }
}
