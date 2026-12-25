# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: นางสาวณัฐณิชา ดวงสกุล
รหัสนักศึกษา: 67103556
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 300

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด): `lib/validators.dart:5-16`
  ```dart
  String? validateTitle(String? v) {
    final trimmed = (v ?? '').trim();
    if (trimmed.isEmpty) {
      return 'กรุณากรอกชื่อหนังสือ';
    }
    if (trimmed.length < minTitle) {
      return 'ชื่อต้องยาวอย่างน้อย \$minTitle ตัวอักษร';
    }
    return null;
  }
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"..."` ข้อความ error ที่ขึ้น: ...  → screenshots/s2_error.png
input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ "ab" ข้อความ error ที่ขึ้น: ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร  → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"..."`
input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ "  abc  "
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด:
ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เรียก .trim() เพื่อตัดช่องว่างหัวและท้ายออกก่อนเช็ก isEmpty และเทียบ trimmed.length < minTitle จึงนับเฉพาะตัวอักษรจริงของชื่อหนังสือ

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด):
บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:54-62` (ภายในบล็อก `if (markedAsFinished == true)`)
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:
ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: ค่า `finished` ในออบเจกต์เปลี่ยนแล้ว แต่หน้า Home ไม่รีเฟรชทันที (ไม่เห็นเส้นขีดฆ่า ไอคอนไม่เปลี่ยน และตัวนับ `m/n` ยังไม่เพิ่มจนกว่าจะเกิด rebuild จากเหตุการณ์อื่น) เพราะ `setState` คือตัวแจ้ง Flutter framework ว่า State เปลี่ยนและต้องเรียก `build()` วาด UI ใหม่
- (ใส่ setState กลับคืนก่อนส่ง)
ใส่ `setState` กลับคืนใน `lib/screens/home_screen.dart` แล้ว (อยู่ในบล็อก `if (markedAsFinished == true)` เพื่อเรียก `build()` อัปเดต UI หลังเปลี่ยน `book.finished = true`)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด):`lib/screens/home_screen.dart:28-41`
  ```dart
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
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ:
ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ค่าที่ได้คือ null และถูกจัดการที่เงื่อนไข if (newBook != null) ซึ่งข้ามการเรียก setState จึงไม่เพิ่มหนังสือลงใน _books
- ทำไมต้องตรวจ mounted หลัง await:
ทำไมต้องตรวจ mounted หลัง await: เพราะระหว่างรอ Navigator.push ผู้ใช้อาจออกจากหน้านี้หรือ State ถูกทำลายไปแล้ว การเรียก setState บน State ที่ไม่อยู่ใน widget tree แล้วจะทำให้เกิดข้อผิดพลาด

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด):
Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่งออบเจกต์ `Book` ผ่าน constructor `DetailScreen(book: book)` ใน `MaterialPageRoute` (`lib/screens/home_screen.dart:48-50`, `lib/screens/detail_screen.dart:7-12`)
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด):
DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่ง `true` ผ่าน `Navigator.of(context).pop(true)` เมื่อกดปุ่ม "อ่านจบแล้ว" (`lib/screens/detail_screen.dart:30-32`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:
list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ที่ `_books` ใน `_HomeScreenState` (`lib/screens/home_screen.dart:20`) เพื่อให้มีเจ้าของลิสต์เพียงแห่งเดียว ส่วน `AddScreen` ทำหน้าที่แค่รับฟอร์มและคืนหนังสือเล่มใหม่กลับไป
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด):
controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): `lib/screens/add_screen.dart:44-49` (`_titleController.dispose()` และ `_pagesController.dispose()`)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ผู้ช่วย AI (Gemini) ช่วยตรวจและปรับโค้ดใน `lib/` (เช่น `AddScreen` validation และ flow การรับส่งข้อมูลระหว่างหน้า) รวมถึงช่วยร่างคำอธิบายและเลขบรรทัดเบื้องต้นสำหรับ `ANSWERS.md`
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจสอบความเข้ากันของ `Book` และ `setState` ใน `HomeScreen` รันแอปทดสอบจริงใน Chrome แคปภาพหน้าจอทั้ง 4 ภาพ และตรวจเลขบรรทัด `ไฟล์:บรรทัด` กับถ้อยคำใน `ANSWERS.md` ให้ตรงกับโค้ดในเครื่องก่อนส่ง
