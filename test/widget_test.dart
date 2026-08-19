import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:job_app/main.dart';

void main() {
  testWidgets('HiredUpApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HiredUpApp());

    // Verify that MaterialApp widget is built.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
