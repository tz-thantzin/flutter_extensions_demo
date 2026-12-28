import 'package:flutter/material.dart';

import '../extensions/ex_part1.dart';
import '../extensions/ex_part2.dart';

class ExtensionPart2Screen extends StatefulWidget {
  const ExtensionPart2Screen({super.key});

  static const routeName = '/extension_part2';

  @override
  State<ExtensionPart2Screen> createState() => _ExtensionPart2ScreenState();
}

class _ExtensionPart2ScreenState extends State<ExtensionPart2Screen> {
  bool _isVisible = true;
  final _searchController = TextEditingController();
  late final VoidCallback _removeDebouncedListener;

  @override
  void initState() {
    super.initState();
    _removeDebouncedListener = _searchController.addDebouncedListener(() {
      debugPrint('Search: ${_searchController.trimmed}');
    });
  }

  @override
  void dispose() {
    _removeDebouncedListener();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.partTwoTitle), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Icon(
              Icons.info,
            ).tooltip('More Information').paddingAll(16).card().center(),

            const SizedBox(height: 20),

            Column(
              children: List.generate(20, (i) => Text('Item $i')),
            ).scrollable().paddingAll(16).card(),

            const SizedBox(height: 20),

            const Text(
              'Stylish Text',
            ).bold().color(Colors.blue).size(18).paddingAll(8),

            const SizedBox(height: 20),

            const Text(
              'Fade In/Out Text',
            ).animateOpacity(visible: _isVisible).paddingAll(12).card(),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => setState(() => _isVisible = !_isVisible),
              child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Type something here...',
              ),
            ).paddingAll(8).card(),

            const SizedBox(height: 20),

            Container(
              width: context.width * 0.8,
              height: context.height * 0.2,
              color: context.isDarkMode ? Colors.black : Colors.white,
              child: Center(child: Text(context.l10n.contextExample)),
            ).paddingAll(16).card(),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => context.showSnackBar(context.l10n.profileSaved),
              child: Text(context.l10n.showSnackBar),
            ),

            const SizedBox(height: 20),

            Text(
              'DateTime: ${now.toShortDate()} ${now.toTime()}',
            ).paddingAll(12).card(),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
