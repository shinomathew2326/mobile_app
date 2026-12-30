import 'package:ev_range_planner/app/main_navigation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('bottom navigation opens the selected feature', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainNavigation()),
    );

    expect(find.text('Ready when you are.'), findsOneWidget);

    await tester.tap(find.text('Charging').last);
    await tester.pumpAndSettle();
    expect(find.text('Find a charge, with context.'), findsOneWidget);

    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    expect(find.text('Ready when you are.'), findsOneWidget);
  });
}
