import 'config.dart';

/// TODO(P2): ชื่อหนังสือต้องมีค่า และยาวอย่างน้อย [minTitle] ตัวอักษรหลัง .trim()
/// คืนข้อความ error เมื่อไม่ผ่าน หรือคืน null เมื่อถูกต้อง
String? validateTitle(String? v) {
  final trimmed = (v ?? '').trim();
  if (trimmed.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }
  if (trimmed.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}

/// TODO(P2): จำนวนหน้าต้องเป็นจำนวนเต็มในช่วง 1 ถึง [maxPages]
String? validatePages(String? v) {
  final raw = (v ?? '').trim();
  if (raw.isEmpty) {
    return 'กรุณากรอกจำนวนหน้า';
  }
  final pages = int.tryParse(raw);
  if (pages == null) {
    return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  }
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

// ใช้สำหรับอ้างอิง import config.dart ให้ไม่ขึ้นเตือน unused
String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';