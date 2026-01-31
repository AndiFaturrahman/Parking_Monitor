import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// PENTING: Ganti 'parking_monitor' dengan nama project Anda jika berbeda
// Cek di file pubspec.yaml bagian 'name:'
import 'package:parking_monitor/main.dart'; 

void main() {
  testWidgets('Jumbo 1080x1920 UI Test', (WidgetTester tester) async {
    // 1. ATUR UKURAN LAYAR TEST (Pura-pura jadi TV 42 Inch Portrait)
    // Ini penting karena kodingan kita pakai MediaQuery
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 1.0;

    // 2. Jalankan Aplikasi
    // (add addPostFrameCallback imitasi agar timer tidak error saat test)
    await tester.pumpWidget(const ParkingApp());

    // 3. CEK HEADER
    expect(find.text('IT TECHNO SOLUTINDO'), findsOneWidget);
    expect(find.text('Parking Monitor System'), findsOneWidget);

    // 4. CEK HERO CONTENT (Lantai 1)
    expect(find.text('LANTAI 1'), findsOneWidget);
    expect(find.text('LOKASI ANDA SAAT INI'), findsOneWidget);
    
    // Cek apakah angka besar slot tersedia muncul (Angka default di kodingan: 142)
    // Kita cari teks yang mengandung angka, atau cukup cari widget text-nya
    expect(find.text('142'), findsOneWidget); 

    // 5. CEK 3 KOTAK INFO
    expect(find.text('TERPAKAI'), findsOneWidget);
    expect(find.text('KAPASITAS'), findsOneWidget);
    expect(find.text('TERSEDIA'), findsOneWidget);

    // 6. CEK FOOTER (Lantai Lain)
    expect(find.text('LANTAI LAIN :'), findsOneWidget);
    // Cek apakah lantai basement muncul
    expect(find.text('Basement'), findsOneWidget);

    // 7. CEK GAUGE (Lingkaran)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Reset ukuran layar setelah test selesai (Clean up)
    addTearDown(tester.view.resetPhysicalSize);
  });
}