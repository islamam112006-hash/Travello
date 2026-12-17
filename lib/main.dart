import 'package:flutter/material.dart';
import 'package:practice_screen_app/splach_screen.dart';

void main() {
  runApp(const TravelloApp());
}

class TravelloApp extends StatelessWidget {
  const TravelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplachScreen(),
    );
  }
}
