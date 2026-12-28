[![BuyMeACoffee](https://www.buymeacoffee.com/assets/img/guidelines/download-assets-sm-2.svg)](https://buymeacoffee.com/devthantziq)

# Flutter Extensions Demo

A small Flutter app that shows Dart extension methods in use. Each part has one file of extensions and one screen that uses them, so you can read the code next to the result.

| Part | Extensions | Screen |
| --- | --- | --- |
| 1 | [ex_part1.dart](lib/extensions/ex_part1.dart) | [extension_part1_screen.dart](lib/screens/extension_part1_screen.dart) |
| 2 | [ex_part2.dart](lib/extensions/ex_part2.dart) | [extension_part2_screen.dart](lib/screens/extension_part2_screen.dart) |
| 3 | [ex_part3.dart](lib/extensions/ex_part3.dart) | [extension_part3_screen.dart](lib/screens/extension_part3_screen.dart) |
| 4 | [ex_part4.dart](lib/extensions/ex_part4.dart) | [extension_part4_screen.dart](lib/screens/extension_part4_screen.dart) |

## Run the app

You need Dart 3.9.2 or newer.

```sh
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Part 1: wrapping widgets

```dart
const Text('Tap me')
    .paddingAll(16)
    .card()
    .onTap(() => debugPrint('tapped'));

Row(
  children: [
    const Text('Left').center().expanded(),
    const Text('Right').center().expanded(),
  ],
);
```

Also here: `paddingSymmetric`, `marginAll`, `visible`, `flexible`, `rounded`, `backgroundColor` and `align`.

## Part 2: text, context and controllers

```dart
const Text('Stylish').bold().color(Colors.blue).size(18);

context.showSnackBar('Saved');
final width = context.width;
final title = context.l10n.appTitle;

DateTime(2025, 3, 7).toShortDate(); // 07/03/2025
```

`addDebouncedListener` waits until the user stops typing. It returns a callback that removes the listener, so keep it and call it in `dispose`:

```dart
late final VoidCallback _removeListener;

@override
void initState() {
  super.initState();
  _removeListener = _controller.addDebouncedListener(_search);
}

@override
void dispose() {
  _removeListener();
  _controller.dispose();
  super.dispose();
}
```

Also here: `tooltip`, `scrollable`, `animateOpacity`, `safe`, `isDarkMode`, `trimmed`, `isEmail`, `toTime` and `isSameDay`.

## Part 3: layout and strings

```dart
const Icon(Icons.extension)
    .sized(width: 72, height: 56)
    .bordered(borderColor: Colors.deepPurple, radius: 10);

'flutter extension examples'.titleCase; // Flutter Extension Examples
'flutter extension examples'.initials; // FE
```

Also here: `paddingOnly`, `marginSymmetric`, `faded`, `quarterTurns`, `isBlank` and `capitalizeFirst`.

## Part 4: numbers, lists, colors and dates

```dart
12.verticalGap; // SizedBox(height: 12)
90.seconds.toClock(); // 01:30
1234567.withCommas; // 1,234,567

const [Text('Profile'), Text('Sign out')].separatedBy(const Divider());
orders.groupBy((order) => order.category);
orders.sumBy((order) => order.price);

nickname.ifBlank('Guest'); // also works when nickname is null
Colors.indigo.lighten(0.2).toHex();
DateTime.now().daysUntil(DateTime(2030));
```

Also here: `horizontalGap`, `darken`, `onColor`, `startOfDay`, `context.colors`, `context.textTheme` and `context.hideKeyboard()`.

## Good to know

- Order matters. `.paddingAll(8).backgroundColor(color)` paints behind the padding, `.backgroundColor(color).paddingAll(8)` doesn't.
- `expanded` and `flexible` only work on direct children of a `Row`, `Column` or `Flex`.
- `visible(false)` takes the widget out of the tree, so it loses its state.
- `withCommas` ignores the locale. Use `NumberFormat` from `intl` if that matters in your app.

## Using these in your own app

Copy the file you need from `lib/extensions/` and import it where you use it. `ex_part2.dart` imports the generated `AppLocalizations` for `context.l10n`. If your app doesn't have that class, delete the import and the `l10n` getter.

## Localization

The app has some English and Spanish strings in `lib/l10n/*.arb` and follows the device language. Most of the example text is English only. After editing an ARB file, run:

```sh
flutter gen-l10n
```

## License

MIT

## Support

Hi 👋 If you find this is useful, you can [buy me a coffee](https://buymeacoffee.com/devthantziq) ☕ to support my work and make my sleepless nights easier.
