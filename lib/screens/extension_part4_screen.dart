import 'package:flutter/material.dart';

import '../extensions/ex_part1.dart';
import '../extensions/ex_part2.dart';
import '../extensions/ex_part4.dart';

const _orders = [
  (item: 'Coffee', category: 'Drinks', price: 3.5),
  (item: 'Sandwich', category: 'Food', price: 6.0),
  (item: 'Tea', category: 'Drinks', price: 2.5),
];

class ExtensionPart4Screen extends StatelessWidget {
  const ExtensionPart4Screen({super.key});

  static const routeName = '/extension_part4';

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final newYear = DateTime(now.year + 1);
    final primary = context.colors.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.partFourTitle),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Example(
            title: 'Numbers and durations',
            children: [
              Text('1234567.withCommas: ${1234567.withCommas}'),
              Text('90.seconds.toClock(): ${90.seconds.toClock()}'),
              Text('75.minutes.toClock(): ${75.minutes.toClock()}'),
            ],
          ),
          _Example(
            title: 'Separated widgets',
            children: const [
              Text('Profile'),
              Text('Notifications'),
              Text('Sign out'),
            ].separatedBy(const Divider()),
          ),
          _Example(
            title: 'Grouping and totals',
            children: [
              for (final MapEntry(:key, :value)
                  in _orders.groupBy((order) => order.category).entries)
                Text('$key: ${value.map((order) => order.item).join(', ')}'),
              Text('Total: ${_orders.sumBy((order) => order.price)}'),
            ],
          ),
          _Example(
            title: 'Colors',
            children: [
              Row(
                children: [
                  for (final color in [
                    primary.darken(0.2),
                    primary,
                    primary.lighten(0.4),
                  ])
                    Text(color.toHex())
                        .color(color.onColor)
                        .paddingAll(12)
                        .center()
                        .backgroundColor(color)
                        .expanded(),
                ],
              ),
            ],
          ),
          _Example(
            title: 'Text fallback and dates',
            children: [
              Text('Signed in as ${'  '.ifBlank('Guest')}'),
              Text('Days until New Year: ${now.daysUntil(newYear)}'),
            ],
          ),
          _Example(
            title: 'Keyboard',
            children: [
              const TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Tap here, then hide the keyboard',
                ),
              ),
              12.verticalGap,
              ElevatedButton(
                onPressed: context.hideKeyboard,
                child: const Text('Hide Keyboard'),
              ),
            ],
          ),
        ].separatedBy(8.verticalGap),
      ),
    );
  }
}

class _Example extends StatelessWidget {
  const _Example({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: context.textTheme.titleMedium),
      8.verticalGap,
      ...children,
    ],
  ).card(padding: const EdgeInsets.all(16));
}
