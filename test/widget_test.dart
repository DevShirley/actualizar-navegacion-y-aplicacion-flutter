import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_5/main.dart';
import 'package:flutter_application_5/screens/state_a_screen.dart';
import 'package:flutter_application_5/screens/state_b_screen.dart';
import 'package:flutter_application_5/screens/state_c_screen.dart';

void main() {
  testWidgets('Navegación desde Home a Estados A/B/C', (WidgetTester tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    // Verifica que los botones nuevos estén presentes
    expect(find.text('Estado A'), findsOneWidget);
    expect(find.text('Estado B'), findsOneWidget);
    expect(find.text('Estado C'), findsOneWidget);

    // Navegar a Estado A
    await tester.tap(find.text('Estado A'));
    await tester.pumpAndSettle();
    expect(find.byType(StateAScreen), findsOneWidget);

    // Volver
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Navegar a Estado B
    await tester.tap(find.text('Estado B'));
    await tester.pumpAndSettle();
    expect(find.byType(StateBScreen), findsOneWidget);

    // Volver
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Navegar a Estado C
    await tester.tap(find.text('Estado C'));
    await tester.pumpAndSettle();
    expect(find.byType(StateCScreen), findsOneWidget);
  });
}