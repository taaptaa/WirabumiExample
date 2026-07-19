// Basic smoke test for the WIRABUMI app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wirabumi/main.dart';

void main() {
  testWidgets('Profil screen renders and Edit Profil opens the edit form', (WidgetTester tester) async {
    await tester.pumpWidget(const WirabumiApp());
    await tester.pumpAndSettle();

    expect(find.text('Halo, Naufal 👋'), findsOneWidget);
    expect(find.text('Batik Kliwon Jaya'), findsOneWidget);

    await tester.tap(find.text('Edit Profil'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Profil'), findsOneWidget);
    expect(find.text('Nama Lengkap'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Naufal 👋'), findsOneWidget);
  });
}
