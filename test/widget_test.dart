import 'package:flutter/material.dart';
import 'package:flutter_extensions_demo/extensions/ex_part2.dart';
import 'package:flutter_extensions_demo/extensions/ex_part3.dart';
import 'package:flutter_extensions_demo/extensions/ex_part4.dart';
import 'package:flutter_extensions_demo/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> openPart(WidgetTester tester, String label) async {
    await tester.pumpWidget(const ProExtensionApp());
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('part 1 toggles the message', (tester) async {
    await openPart(tester, 'Extension Part 1');
    // Network images always fail with a 400 in widget tests.
    expect(tester.takeException(), isA<NetworkImageLoadException>());

    expect(find.text('This text can be hidden.'), findsOneWidget);

    await tester.ensureVisible(find.text('Hide Message'));
    await tester.tap(find.text('Hide Message'));
    await tester.pump();

    expect(find.text('This text can be hidden.'), findsNothing);
    expect(find.text('Show Message'), findsOneWidget);
  });

  testWidgets('part 2 shows a snackbar', (tester) async {
    await openPart(tester, 'Extension Part 2');

    await tester.ensureVisible(find.text('Show SnackBar'));
    await tester.tap(find.text('Show SnackBar'));
    await tester.pump();

    expect(find.text('Profile saved successfully!'), findsOneWidget);
  });

  testWidgets('part 3 renders the string helpers', (tester) async {
    await openPart(tester, 'Extension Part 3');

    await tester.scrollUntilVisible(find.text('Initials: FE'), 200);

    expect(find.text('Title case: Flutter Extension Examples'), findsOneWidget);
  });

  testWidgets('part 4 renders and hides the keyboard', (tester) async {
    await openPart(tester, 'Extension Part 4');

    expect(find.text('90.seconds.toClock(): 01:30'), findsOneWidget);
    expect(find.text('Drinks: Coffee, Tea'), findsOneWidget);
    expect(find.text('Total: 12.0'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Hide Keyboard'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Hide Keyboard'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('Hide Keyboard'));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('debounced listener ignores cursor moves', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var calls = 0;
    final removeListener = controller.addDebouncedListener(() => calls++);

    controller.text = 'fl';
    controller.text = 'flutter';
    await tester.pump(const Duration(milliseconds: 500));
    expect(calls, 1);

    controller.selection = const TextSelection.collapsed(offset: 2);
    await tester.pump(const Duration(milliseconds: 500));
    expect(calls, 1);

    controller.text = 'dart';
    removeListener();
    await tester.pump(const Duration(milliseconds: 500));
    expect(calls, 1);
  });

  test('text style helpers keep rich text and the existing style', () {
    const span = TextSpan(text: 'rich');
    const text = Text.rich(
      span,
      style: TextStyle(fontSize: 18),
      textScaler: TextScaler.linear(2),
    );

    final styled = text.bold().color(Colors.blue);

    expect(styled.textSpan, span);
    expect(styled.textScaler, const TextScaler.linear(2));
    expect(styled.style?.fontSize, 18);
    expect(styled.style?.fontWeight, FontWeight.bold);
    expect(styled.style?.color, Colors.blue);
  });

  test('string helpers handle extra whitespace and emoji', () {
    expect('  hello   world '.titleCase, 'Hello World');
    expect('🎉 party time'.initials, '🎉P');
    expect('   '.initials, isEmpty);
    expect(''.capitalizeFirst, isEmpty);
  });

  test('dates are zero padded', () {
    final date = DateTime(2025, 3, 7, 9, 5);

    expect(date.toShortDate(), '07/03/2025');
    expect(date.toTime(), '09:05');
  });

  test('durations format as a clock', () {
    expect(5.seconds.toClock(), '00:05');
    expect((1.hours + 2.minutes + 3.seconds).toClock(), '1:02:03');
    expect((-5).seconds.toClock(), '00:00');
  });

  test('withCommas groups thousands', () {
    expect(999.withCommas, '999');
    expect(1000.withCommas, '1,000');
    expect((-123456).withCommas, '-123,456');
  });

  test('separatedBy only adds separators between widgets', () {
    const a = Text('a');
    const b = Text('b');
    const divider = Divider();

    expect(<Widget>[].separatedBy(divider), isEmpty);
    expect([a].separatedBy(divider), [a]);
    expect([a, b].separatedBy(divider), [a, divider, b]);
  });

  test('groupBy and sumBy', () {
    expect([1, 2, 3].groupBy((n) => n.isOdd), {
      true: [1, 3],
      false: [2],
    });
    expect([1, 2.5].sumBy((n) => n), 3.5);
    expect(<int>[].sumBy((n) => n), 0);
  });

  test('ifBlank falls back on null and whitespace', () {
    expect(null.ifBlank('Guest'), 'Guest');
    expect('  '.ifBlank('Guest'), 'Guest');
    expect('Sam'.ifBlank('Guest'), 'Sam');
  });

  test('color helpers', () {
    const color = Color(0xFF0000FF);

    expect(color.toHex(), '#0000FF');
    expect(color.onColor, Colors.white);
    expect(Colors.yellow.onColor, Colors.black);
    expect(color.lighten(2).toHex(), '#FFFFFF');
    expect(color.darken(2).toHex(), '#000000');
  });

  test('daysUntil counts calendar days', () {
    final lateEvening = DateTime(2025, 3, 7, 23, 59);

    expect(lateEvening.daysUntil(DateTime(2025, 3, 8)), 1);
    expect(lateEvening.daysUntil(lateEvening.startOfDay), 0);
    expect(DateTime(2025, 3).daysUntil(DateTime(2025, 4)), 31);
  });
}
