import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/worldskills_a1/main.dart';

void main() {
  testWidgets('home -> name -> game -> pause flow', (tester) async {
    await tester.pumpWidget(const FrenchDessertCollectorApp());

    expect(find.text('French dessert collector'), findsOneWidget);
    expect(find.text('Game Start'), findsOneWidget);

    await tester.tap(find.text('Game Start'));
    await tester.pumpAndSettle();

    expect(find.text('Player Name'), findsWidgets);
    await tester.tap(find.text('Start'));
    await tester.pump();
    expect(find.text('Please enter your name'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Alice');
    await tester.tap(find.text('Start'));
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(find.text('Score: 0'), findsOneWidget);
    final pauseButton = find.byWidgetPredicate(
      (widget) => widget is IconButton && widget.tooltip == 'Pause',
    );
    expect(pauseButton, findsOneWidget);

    await tester.tap(pauseButton);
    await tester.pump();
    expect(find.text('Game pause'), findsOneWidget);
    expect(find.byKey(const ValueKey('pause_continue')), findsOneWidget);
    expect(find.byKey(const ValueKey('pause_restart')), findsOneWidget);
    expect(find.byKey(const ValueKey('pause_quit')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('pause_restart')));
    await tester.pump();
    expect(
      find.text('Do you want to reset the current game progress?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(find.text('Game pause'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('pause_continue')));
    await tester.pump();
    expect(find.text('Game pause'), findsNothing);
  });
}
