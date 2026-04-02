import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:learning/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const SkillPathApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
