import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// หน้าหลัก (Home): แสดงรายการบันทึกการอ่าน
/// - TODO(P1): AppBar มีรหัสนักศึกษา และสถานะว่างแสดง "ยังไม่มีหนังสือ กด + เพื่อเพิ่ม"
/// - TODO(P3): แต่ละแถวใช้ Row (ห้ามใช้ ListTile) + ตัวนับ "อ่านจบ m/n เล่ม" + ชื่อยาวไม่ล้น
/// - TODO(P4): FAB เปิด AddScreen และรอรับ Book
/// - TODO(P5): แตะแถวเปิด DetailScreen(book: ...) และรอรับ true
/// - TODO(P6): ลิสต์มีเจ้าของที่เดียวใน _HomeScreenState
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO(P6): เจ้าของลิสต์หนังสือมีเพียงแห่งเดียว
  final List<Book> _books = [];

  int get _finishedCount => _books.where((book) => book.finished).length;

  Future<void> _openAddScreen() async {
    final newBook = await Navigator.of(context).push<Book>(
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );

    if (!mounted) return;

    if (newBook != null) {
      setState(() {
        _books.add(newBook);
      });
    }
  }

  Future<void> _openDetailScreen(Book book) async {
    final markedAsFinished = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );

    if (!mounted) return;

    if (markedAsFinished == true) {
      setState(() {
        book.finished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final finished = _finishedCount;
    final total = _books.length;

    return Scaffold(
      appBar: AppBar(title: Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              'อ่านจบ $finished/$total เล่ม',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: _books.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final book = _books[index];

                      return InkWell(
                        onTap: () => _openDetailScreen(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                child: Text('${book.pages}'),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  book.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}