import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petcare_app/main.dart';

void main() {
  testWidgets('PetCareApp renders initial title', (WidgetTester tester) async {
    await tester.pumpWidget(const PetCareApp());

    expect(find.text('PetCare'), findsOneWidget);
    expect(find.text('PetCare MVP'), findsOneWidget);
    expect(find.byIcon(Icons.pets), findsOneWidget);
  });
}
