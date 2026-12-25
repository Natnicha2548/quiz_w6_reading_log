/// โมเดลหนังสือ 1 เล่มในบันทึกการอ่าน
class Book {
  /// สร้างออบเจกต์หนังสือด้วยชื่อเรื่องและจำนวนหน้า
  Book(this.title, this.pages);

  /// ชื่อหนังสือ
  final String title;

  /// จำนวนหน้าทั้งหมด
  final int pages;

  /// สถานะว่าอ่านจบแล้วหรือยัง
  bool finished = false;
}