import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gpdi_sibulele/app.dart';

void main() {
  testWidgets('home page renders primary sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GpdiSibuleleApp());

    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Shalom, Jemaat'), findsOneWidget);
    expect(find.text('Jadwal Ibadah'), findsOneWidget);
    expect(find.text('Hubungi Kami'), findsOneWidget);
    expect(find.text('Kirim Pesan Doa'), findsOneWidget);
  });

  testWidgets('menu button opens public drawer', (WidgetTester tester) async {
    await tester.pumpWidget(const GpdiSibuleleApp());

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Syalom'), findsOneWidget);
    expect(find.text('Jadwal Ibadah'), findsWidgets);
    expect(find.text('Profil Gereja'), findsWidgets);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('drawer navigates to jadwal ibadah page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GpdiSibuleleApp());

    await tester.tap(find.byIcon(Icons.menu_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jadwal Ibadah').last);
    await tester.pumpAndSettle();

    expect(find.text('Ibadah Raya'), findsOneWidget);
    expect(find.text('Event Gereja'), findsOneWidget);
    expect(find.text('Natal Gereja'), findsOneWidget);
  });

  testWidgets('drawer navigates to profile, ministry, and gallery pages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GpdiSibuleleApp());

    await tester.tap(find.byIcon(Icons.menu_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil Gereja').last);
    await tester.pumpAndSettle();
    expect(find.text('Visi & Misi'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pelayanan').last);
    await tester.pumpAndSettle();
    expect(find.text('Temukan Panggilan Anda'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Galeri').last);
    await tester.pumpAndSettle();
    expect(find.text('KATEGORI EKSPLORASI'), findsOneWidget);
    expect(find.text('Berbagi Kasih'), findsOneWidget);
  });
}
