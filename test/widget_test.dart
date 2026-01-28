import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:finpi/main.dart';
import 'package:finpi/widgets/custom_app_bar.dart';

void main() {
  testWidgets('App renders dashboard correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FinPiApp());

    // Verify key elements are present.
    expect(find.byType(CustomAppBar), findsOneWidget);
    expect(find.text('Meus Investimentos'), findsOneWidget);
    expect(find.text('Metas de Investimentos'), findsOneWidget);
  });
}
