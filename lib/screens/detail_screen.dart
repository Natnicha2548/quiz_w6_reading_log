import 'package:flutter/material.dart';

import '../models/book.dart';

/// หน้าแสดงรายละเอียดหนังสือทีละเล่ม (TODO(P5))
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  /// หนังสือที่ถูกเลือกมาจากหน้า Home
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              book.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text('จำนวนหน้า: ${book.pages} หน้า'),
            const SizedBox(height: 8),
            Text(
              book.finished ? 'สถานะ: อ่านจบแล้ว' : 'สถานะ: ยังไม่อ่านจบ',
            ),
            const Spacer(),
            FilledButton(
              onPressed: book.finished
                  ? null
                  : () => Navigator.of(context).pop(true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}