import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_truck/main.dart';

void main() {
  testWidgets('Truck Adda app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TruckAddaApp());

    // Verify that the app loads successfully
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // Verify that TRUCK ADDA text appears (in nav, hero, and footer)
    expect(find.text('TRUCK ADDA'), findsWidgets);
  });
}
