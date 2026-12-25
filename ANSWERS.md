# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: ณัฐปภัสร์ ปุริมายะตา
รหัสนักศึกษา: 67118901
ค่าของฉัน (จาก lib/config.dart): minTitle = 4 · maxPages = 300

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:3-12`):
  ```dart
  String? validateTitle(String? v) {
    final text = (v ?? '').trim();
    if (text.isEmpty) {
      return 'กรุณากรอกชื่อหนังสือ';
    }
    if (text.length < minTitle) {
      return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    }
    return null;
  }
  ```
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"bbb"` ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร` → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  Dart  "`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะใน `lib/validators.dart:4` สั่ง `.trim()` ตัดช่องว่างหัวท้ายทิ้งไปก่อน แล้วค่อยเอาไปเช็กว่าว่างไหม (`lib/validators.dart:5`) กับเช็กความยาวว่าน้อยกว่า 4 ไหม (`lib/validators.dart:8`) พิมพ์ `"  Dart  "` มาก็เลยถูกนับจริงแค่ 4 ตัวพอดีขอบ และตอนกดบันทึกใน `lib/screens/add_screen.dart:28` ก็ `.trim()` ก่อนสร้าง `Book` อีกรอบ ช่องว่างเลยไม่ติดไปด้วย

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (`lib/screens/home_screen.dart:40-42`):
  ```dart
  setState(() {
    book.finished = true;
  });
  ```
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: พอลบออกแล้วลองกด "อ่านจบแล้ว" กลับมาหน้า Home หน้าจอนิ่งเหมือนเดิมเลย ชื่อยังไม่ขีดฆ่า ไอคอนยังเป็นรูปหนังสือเปิด และตัวนับ "อ่านจบ m/n เล่ม" ก็ไม่ขยับ ทั้งที่จริง ๆ ค่า `book.finished` ข้างในเปลี่ยนเป็น `true` ไปแล้ว (ลองกดเข้าหน้า Detail อีกรอบจะเห็นสถานะเปลี่ยนแล้ว) ที่หน้า Home ไม่อัปเดตเพราะแก้ค่าตัวแปรเฉย ๆ โดยไม่เรียก `setState()` ตัว Flutter เลยไม่รู้ว่าต้องรัน `build()` วาดหน้าจอใหม่
- (ใส่ setState กลับคืนก่อนส่งแล้วที่ `lib/screens/home_screen.dart:40-42`)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:20-31`):
  ```dart
  Future<void> _openAdd() async {
    final added = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (added != null) {
      setState(() {
        _books.add(added);
      });
    }
  }
  ```
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: จะได้ค่า `null` กลับมาเก็บใน `added` แล้วบรรทัด `lib/screens/home_screen.dart:26` (`if (added != null)`) จะดักไว้ ทำให้ไม่เข้าไปเพิ่มข้อมูลลงใน `_books`
- ทำไมต้องตรวจ mounted หลัง await: เพราะตอนที่ `await Navigator.push(...)` รออยู่หน้าอื่น หน้า Home อาจจะถูกปิดหรือถูกถอดออกจากหน้าจอไปแล้ว การเช็ก `if (!mounted) return;` ที่ `lib/screens/home_screen.dart:25` ช่วยกันไม่ให้ไปเรียก `setState()` กับหน้าที่ไม่อยู่แล้ว ไม่งั้นแอปจะพังเกิด error

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (`lib/screens/home_screen.dart:36` และ `lib/screens/detail_screen.dart:6`): ส่งอ็อบเจกต์ `book` ของแถวที่แตะ ผ่าน constructor `DetailScreen(book: book)`
- DetailScreen ส่งอะไรกลับ (`lib/screens/detail_screen.dart:31`): ส่งค่า `bool` เป็น `true` กลับผ่าน `Navigator.pop(context, true)` ตอนกดปุ่ม "อ่านจบแล้ว" (ถ้ากด Back เฉย ๆ จะได้ `null`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: list `_books` เก็บไว้ที่ `_HomeScreenState` (`lib/screens/home_screen.dart:16`) ที่เดียวเลย ที่ไม่เก็บใน `AddScreen` เพราะหน้า Add เปิดมาแค่ชั่วคราวตอนกด `+` พอกดบันทึกหรือย้อนกลับมันก็ถูก `dispose` ทิ้งทันที ถ้าเก็บไว้ในนั้นข้อมูลจะหายหมด และหน้า Home ก็จะเอาไปโชว์หรือส่งต่อให้หน้า Detail ไม่ได้
- controller ถูก dispose ที่ไหน (`lib/screens/add_screen.dart:19-23`): อยู่ในเมธอด `dispose()` ของ `_AddScreenState` โดยเรียก `_titleCtrl.dispose()` บรรทัด 20 และ `_pagesCtrl.dispose()` บรรทัด 21

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Gemini ช่วยวางโครงโค้ด 3 หน้าจอ (P1–P6) เช็กเงื่อนไข validation และจัดระเบียบคำตอบใน ANSWERS.md รวมถึงเปิดดูแนวทาง Form/Validator จาก Lab L3 และ Navigation จาก Lab L4 ที่เคยทำไว้
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: แก้รหัสนักศึกษาใน `lib/config.dart` เป็น `67118901`, รัน `flutter analyze` กับ `flutter test` จนผ่านหมด, รันลองเล่นเองใน Android Emulator ครบทุกเคส (ลองลบ `setState` ในข้อ A2 ดูอาการจริงแล้วใส่คืน), แก้เคสผิดขอบในรูป `s2_error.png` ให้เป็น `bbb` (ยาว 3 ตัว) และไล่เช็กเลข `ไฟล์:บรรทัด` กับไฟล์จริงทุกข้อก่อนแพ็กส่ง