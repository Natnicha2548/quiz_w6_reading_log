/// Personal settings: every student gets different validation limits.
/// TODO(P1): put YOUR student ID here (digits only). Everything else is computed.
const studentId = '6700000000';

int _digit(int fromEnd) =>
    int.parse(studentId[studentId.length - 1 - fromEnd]);

/// Minimum title length after trim: 3, 4 or 5.
final int minTitle = 3 + _digit(0) % 3;

/// Maximum number of pages: 300, 400, 500, 600 or 700.
final int maxPages = 300 + 100 * (_digit(1) % 5);

/// การตั้งค่าเฉพาะบุคคล: นักศึกษาแต่ละคนจะได้เกณฑ์การตรวจสอบไม่เหมือนกัน
/// TODO(P1): ใส่รหัสนักศึกษาของตัวเองตรงนี้ (ตัวเลขล้วนเท่านั้น) ส่วนที่เหลือจะคำนวณให้อัตโนมัติ
/// เปลี่ยนค่าตัวอย่างด้านล่างเป็นรหัสนักศึกษา 67103556 เพื่อให้ minTitle, maxPages
/// และแถบ AppBar ของหน้า Home ตรงกับข้อมูลของตัวเอง
const studentId = '67103556';

/// ดึงเลขโดด 1 ตัวจาก [studentId] โดยนับจากขวาสุด
/// `fromEnd = 0` คือหลักสุดท้าย ส่วน `fromEnd = 1` คือหลักรองสุดท้าย
int _digit(int fromEnd) =>
    int.parse(studentId[studentId.length - 1 - fromEnd]);

/// ความยาวขั้นต่ำของชื่อหนังสือหลังตัดช่องว่างหัว-ท้าย (.trim()): ได้ 3, 4 หรือ 5
/// คำนวณจากหลักสุดท้ายของ [studentId] มอดูโล 3
final int minTitle = 3 + _digit(0) % 3;

/// จำนวนหน้าสูงสุดของหนังสือ: ได้ 300, 400, 500, 600 หรือ 700
/// คำนวณจากหลักรองสุดท้ายของ [studentId] มอดูโล 5
final int maxPages = 300 + 100 * (_digit(1) % 5);