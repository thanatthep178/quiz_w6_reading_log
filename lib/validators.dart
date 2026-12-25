import 'config.dart';

/// TODO(P2): title is required and at least [minTitle] characters after trim.
/// Return an error message, or null when the value is valid.
String? validateTitle(String? v) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (t.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

/// TODO(P2): pages is a whole number from 1 to [maxPages].
String? validatePages(String? v) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return 'กรุณากรอกจำนวนหน้า';
  final n = int.tryParse(t);
  if (n == null) return 'กรุณากรอกเป็นจำนวนเต็ม';
  if (n < 1 || n > maxPages) return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  return null;
}

// Used so the import is not reported as unused before you write the code.
String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';