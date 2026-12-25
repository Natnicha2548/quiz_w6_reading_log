import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

/// จุดเริ่มต้นของแอปพลิเคชันบันทึกการอ่าน
void main() => runApp(const ReadingLogApp());

/// Widget หลักของแอป ทำหน้าที่กำหนดธีมและหน้าแรก
class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reading log',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}