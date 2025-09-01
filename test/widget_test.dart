import 'package:flutter_test/flutter_test.dart';
import 'package:littlearabee/main.dart'; // Pastikan nama paketnya sesuai

void main() {
  testWidgets('Little Arabee home screen loads correctly', (
    WidgetTester tester,
  ) async {
    // Build aplikasi utama
    await tester.pumpWidget(const LittleArabeeApp());

    // Tunggu build selesai
    await tester.pumpAndSettle();

    // Cek apakah tombol/menu "Belajar" muncul
    expect(find.text('Belajar'), findsOneWidget);
  });
}
