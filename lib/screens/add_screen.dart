import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// หน้าเพิ่มหนังสือ (AddScreen)
/// - TODO(P2): ฟอร์ม 2 ช่อง แสดง error ใต้ช่อง และปุ่มบันทึกทำงานเฉพาะเมื่อผ่านทุกช่อง
/// - TODO(P4): กดบันทึกแล้ว pop ส่ง Book กลับไปให้ Home (ถ้ากด Back จะไม่ได้อะไร)
/// - TODO(P6): คืนทรัพยากร (dispose) ของ controller ที่สร้างใน State
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  // คีย์สำหรับเรียก validate() ของฟอร์ม
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controller สำหรับดึงข้อความจากช่องกรอกทั้งสองช่อง
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _pagesController = TextEditingController();

  // ใช้สลับ autovalidateMode หลังจากกดปุ่ม "บันทึก" ครั้งแรก
  bool _submitted = false;

  // ตรวจสอบความถูกต้องของฟอร์ม เมื่อผ่านให้สร้าง Book แล้ว pop กลับไปให้ Home
  void _onSave() {
    setState(() {
      _submitted = true;
    });

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final title = _titleController.text.trim();
    final pages = int.parse(_pagesController.text.trim());
    final newBook = Book(title, pages);

    Navigator.of(context).pop(newBook);
  }

  @override
  void dispose() {
    // TODO(P6): คืนหน่วยความจำของ TextEditingController ทุกตัวก่อนทำลาย State
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          // ยังไม่ฟ้อง error ตั้งแต่เปิดหน้า จะเริ่มตรวจซ้ำตอนพิมพ์ต่อหลังกดบันทึกครั้งแรก
          autovalidateMode: _submitted
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ช่องกรอกชื่อหนังสือ ใช้เส้นขีดล่างตามภาพตัวอย่างและตรวจด้วย validateTitle
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                validator: validateTitle,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              // ช่องกรอกจำนวนหน้า ใช้แป้นพิมพ์ตัวเลขและตรวจด้วย validatePages
              TextFormField(
                controller: _pagesController,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                keyboardType: TextInputType.number,
                validator: validatePages,
                onFieldSubmitted: (_) => _onSave(),
              ),
              const SizedBox(height: 24),
              // ปุ่มบันทึกยังกดได้เพื่อกระตุ้น validate และโชว์ error ใต้ช่องเมื่อไม่ผ่าน
              FilledButton(
                onPressed: _onSave,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}