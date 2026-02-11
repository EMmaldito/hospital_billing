// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

// import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:billing_exam/main.dart';

void main() {
  testWidgets('App launches and shows dashboard', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HospitalBillingApp());

    // Verify that the dashboard shows the title
    expect(find.text('Hospital Billing System'), findsOneWidget);

    // Verify that menu items are present
    expect(find.text('Patients'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Items'), findsOneWidget);
    expect(find.text('New Billing'), findsOneWidget);
    expect(find.text('Billing History'), findsOneWidget);
  });
}
