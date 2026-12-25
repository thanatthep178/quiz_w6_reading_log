# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: Thanatthep Petchaboon
รหัสนักศึกษา: 67112938
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 600

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:5-10`):
```dart
String? validateTitle(String? v) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (t.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"abcd"` ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร` → `screenshots/s2_error.png` (และช่องจำนวนหน้ากรอก `"601"` ขึ้น `จำนวนหน้าต้องอยู่ระหว่าง 1–600`)
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  abcde  "`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะบรรทัดที่ 6 (`final t = v?.trim() ?? '';`) เรียก `trim()` ตัดช่องว่างหัวท้ายออกก่อนแล้วค่อยนำ `t.length` ไปเทียบกับ `minTitle` ดังนั้นช่องว่างหน้า/หลังจึงไม่ถูกนับรวมในความยาวชื่อหนังสือ ทำให้ `"  abcde  "` เหลือความยาว 5 เท่ากับ `minTitle` พอดีจึงผ่านเงื่อนไข

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (`lib/screens/home_screen.dart:33`): `setState(() => book.finished = true);`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน `book.finished = true;` ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: เมื่อกด `อ่านจบแล้ว` กลับมาจากหน้า Detail หน้า Home ยังไม่เปลี่ยนทันที (ชื่อยังไม่ขีดฆ่า ไอคอนยังเป็นรูปหนังสือเปิด และตัวนับยังเท่าเดิม) เพราะ `book.finished` ในหน่วยความจำถูกเปลี่ยนเป็น `true` แล้ว แต่ไม่ได้เรียก `setState()` เพื่อบอก Flutter ให้รัน `build()` วาดหน้าจอใหม่ (หากแตะเปิดเล่มเดิมเข้าไปดูหน้า Detail หรือมีการอัปเดตหน้าจอใหม่ เช่น เพิ่มหนังสืออีกเล่ม จึงจะเห็นสถานะที่เปลี่ยนแล้ว)
- (ใส่ setState กลับคืนก่อนส่ง: คืนค่า `setState(() => book.finished = true);` ที่ `lib/screens/home_screen.dart:33` แล้ว)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:19-24`):
```dart
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute<Book>(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
```
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คือ `null` และบรรทัดที่จัดการคือ `lib/screens/home_screen.dart:23` (`if (!mounted || book == null) return;`) ซึ่งสั่งจบเมธอดทันทีโดยไม่เรียก `setState` เพื่อเพิ่มข้อมูลลง `_books`
- ทำไมต้องตรวจ mounted หลัง await: เพราะระหว่างรอผลลัพธ์จาก `await Navigator.push(...)` ตัว `State` ของ `HomeScreen` อาจถูกนำออกจากหน้าจอ (`dispose`) ไปแล้ว หากไม่ตรวจ `mounted` ก่อนเรียก `setState()` อาจเกิด error ประเภท `setState() called after dispose()`

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (`lib/screens/home_screen.dart:28-31`): ส่งออบเจกต์ `Book` (`book`) ของแถวที่ผู้ใช้แตะ ผ่าน constructor `DetailScreen(book: book)` ในคำสั่ง `Navigator.push<bool>(...)`
- DetailScreen ส่งอะไรกลับ (`lib/screens/detail_screen.dart:31`): ส่งค่า `bool` คือ `true` กลับผ่าน `Navigator.pop(context, true)` เมื่อผู้ใช้กดปุ่ม `อ่านจบแล้ว` (และถ้ากด Back จะได้ค่า `null`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: ลิสต์ `final List<Book> _books = [];` อยู่ที่ `_HomeScreenState` (`lib/screens/home_screen.dart:16`) เพียงที่เดียว เพราะ `HomeScreen` เป็นหน้าหลักที่ต้องใช้แสดงรายการและคำนวณตัวนับตลอดการใช้งาน หากไปเก็บไว้ใน `AddScreen` ข้อมูลจะหายทันทีเมื่อ `AddScreen` ถูกปิด (`pop`) และถูก `dispose()` ออกจาก navigation stack
- controller ถูก dispose ที่ไหน (`lib/screens/add_screen.dart:19-23`): ถูกเรียกในเมธอด `dispose()` ของ `_AddScreenState` โดยสั่ง `_titleController.dispose();` (บรรทัดที่ 20) และ `_pagesController.dispose();` (บรรทัดที่ 21) ก่อน `super.dispose();`

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
ใส่รหัสนักศึกษา `67112938` ใน `lib/config.dart` เอง, ย้ายเปิดโฟลเดอร์ `quiz_w6_reading_log` ให้ถูกต้อง, รัน `flutter test` และรันแอปจริงบน Chrome มุมมองมือถือ, เก็บภาพหน้าจอ `s1_empty.png`–`s4_done.png` ด้วยตัวเอง, ทดสอบกรณีขอบและทดลองลบ `setState` ดูผลจริง รวมถึงตรวจสอบเลขบรรทัดในโค้ดที่ส่งทั้งหมดก่อนแพ็กไฟล์