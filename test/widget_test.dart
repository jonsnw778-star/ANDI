
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:andi_app/main.dart';

void main() {
  testWidgets('ANDI app starts successfully', (tester) async {
    await tester.pumpWidget(const AndiApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
