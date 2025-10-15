import 'package:flutter/material.dart';

import 'getStartedScreen.dart';

void main() => runApp(const SoopApp());

class SoopApp extends StatelessWidget {
  const SoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const GetStartedScreen(),
    );
  }
}
