import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_companion_app/app/theme/app_theme.dart';
import 'package:valorant_companion_app/features/practice/practice_catalog.dart';
import 'package:valorant_companion_app/features/practice/practice_screen.dart';
import 'package:valorant_companion_app/features/practice/practice_setup.dart';

Widget _practiceApp() => ProviderScope(
  child: MaterialApp(theme: AppTheme.darkTheme, home: const PracticeScreen()),
);

Future<void> _tap(WidgetTester tester, String label) async {
  final control = find.text(label);
  await tester.scrollUntilVisible(control, 150);
  await tester.pumpAndSettle();
  await tester.tap(control);
  await tester.pumpAndSettle();
}

Future<void> _chooseAgent(
  WidgetTester tester,
  String query,
  String name,
) async {
  await tester.enterText(find.byType(TextField), query);
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(ListTile, name));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('each agent on the roster has three complete setups on each map', () {
    expect(practiceAgents.map((agent) => agent.name), [
      'Astra',
      'Breach',
      'Brimstone',
      'Chamber',
      'Clove',
      'Cypher',
      'Deadlock',
      'Fade',
      'Gekko',
      'Harbor',
      'Hush',
      'Iso',
      'Jett',
      'KAY/O',
      'Killjoy',
      'Miks',
      'Neon',
      'Omen',
      'Phoenix',
      'Raze',
      'Reyna',
      'Sage',
      'Skye',
      'Sova',
      'Tejo',
      'Veto',
      'Viper',
      'Vyse',
      'Waylay',
      'Yoru',
    ]);
    expect(practiceAgents.map((agent) => agent.id).toSet(), hasLength(30));
    for (final agent in practiceAgents) {
      expect(agent.setups.map((setup) => setup.id).toSet(), hasLength(6));
      for (final map in PracticeMap.values) {
        expect(agent.setups.where((setup) => setup.map == map), hasLength(3));
      }
      for (final setup in agent.setups) {
        expect(setup.title, isNotEmpty);
        expect(setup.goal, isNotEmpty);
        expect(setup.placements, isNotEmpty);
        for (final placement in setup.placements) {
          expect(placement.ability, isNotEmpty);
          expect(placement.location, isNotEmpty);
        }
        expect(setup.holdPosition, isNotEmpty);
        expect(setup.check, isNotEmpty);
      }
    }
  });

  testWidgets(
    'finishes a session and prioritizes missed setups after reopening',
    (tester) async {
      await tester.pumpWidget(_practiceApp());
      await tester.pumpAndSettle();
      await _chooseAgent(tester, 'killjoy', 'Killjoy');
      await _tap(tester, 'Practice Bind');

      expect(find.text('Hold A Lamps'), findsOneWidget);
      expect(find.text('Where to play'), findsNothing);
      await _tap(tester, 'Reveal setup');
      expect(find.text('Where to play'), findsOneWidget);
      await _tap(tester, 'Got it');

      expect(find.text('Catch the Hookah drop'), findsOneWidget);
      expect(find.text('Where to play'), findsNothing);
      await _tap(tester, 'Reveal setup');
      await _tap(tester, 'Practice again');

      expect(find.text('Delay B Long'), findsOneWidget);
      await _tap(tester, 'Reveal setup');
      await _tap(tester, 'Got it');

      expect(find.text('Session complete'), findsOneWidget);
      expect(find.text('2 got it · 1 to practice again'), findsOneWidget);
      await _tap(tester, 'Back to maps');
      expect(find.text('2 of 3 setups marked Got it'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      final preferences = await SharedPreferences.getInstance();
      await preferences.reload();
      await tester.pumpWidget(_practiceApp());
      await tester.pumpAndSettle();
      await _chooseAgent(tester, 'killjoy', 'Killjoy');

      expect(find.text('2 of 3 setups marked Got it'), findsOneWidget);
      expect(find.text('0 of 3 setups marked Got it'), findsOneWidget);
      await _tap(tester, 'Practice Bind');
      expect(find.text('Catch the Hookah drop'), findsOneWidget);
      expect(find.text('Setup 1 of 3'), findsOneWidget);
    },
  );

  testWidgets('keeps the Haven result when leaving a session early', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_practiceApp());
    await tester.pumpAndSettle();
    await _chooseAgent(tester, 'killjoy', 'Killjoy');
    await _tap(tester, 'Practice Haven');
    expect(find.text('Watch the A Long entrance'), findsOneWidget);
    await _tap(tester, 'Reveal setup');
    await _tap(tester, 'Got it');
    expect(find.text('Deny the B default plant'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('1 of 3 setups marked Got it'), findsOneWidget);
    await _tap(tester, 'Practice Haven');
    expect(find.text('Deny the B default plant'), findsOneWidget);
  });

  testWidgets(
    'loads existing Killjoy data and saves another agent separately',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'killjoy_practice_v1_bind-b-hookah': 'practiceAgain',
      });
      await tester.pumpWidget(_practiceApp());
      await tester.pumpAndSettle();

      await _chooseAgent(tester, 'kayo', 'KAY/O');
      await _tap(tester, 'Practice Bind');
      expect(find.text('Suppress the Truck-side hold'), findsOneWidget);
      await _tap(tester, 'Reveal setup');
      expect(find.text('ZERO/point'), findsOneWidget);
      await _tap(tester, 'Got it');
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('1 of 3 setups marked Got it'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await _chooseAgent(tester, 'killjoy', 'Killjoy');
      expect(find.text('1 of 3 setups marked Got it'), findsNothing);
      await _tap(tester, 'Practice Bind');
      expect(find.text('Catch the Hookah drop'), findsOneWidget);

      final preferences = await SharedPreferences.getInstance();
      await preferences.reload();
      expect(preferences.getString('kayo_practice_v1_bind-a-knife'), 'gotIt');
      expect(
        preferences.getString('killjoy_practice_v1_bind-b-hookah'),
        'practiceAgain',
      );
    },
  );
}
