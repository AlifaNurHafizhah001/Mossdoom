import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:justtry/main.dart';

void main() {
  testWidgets('Gronur App render test', (WidgetTester tester) async {
    // Jalankan aplikasi
    await tester.pumpWidget(const GronurApp());

    // Verifikasi apakah widget Image muncul (karena teks 'Gronur' sudah tidak ada)
    expect(find.byType(Image), findsOneWidget);

    // Verifikasi teks Welcome belum muncul saat splash
    expect(find.text('Welcome to Grocery Shop'), findsNothing);
  });
}
