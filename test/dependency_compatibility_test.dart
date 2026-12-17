import 'package:dynamic_properties_panel/soft_saas_ui/components/rich_text_toolbar.dart';
import 'package:dynamic_properties_panel/soft_saas_ui/components/size_picker_inspector.dart';
import 'package:dynamic_properties_panel/soft_saas_ui/icons/lucide_icon_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:textf/textf.dart';

void main() {
  test('saved icon names still resolve to their current Lucide glyphs', () {
    const aliases = {
      'link_2': 'link_horizontal',
      'unlink': 'link_broken',
      'bold': 'letter_b',
      'music': 'eighth_notes',
      'circle_alert': 'circle_exclamation_point',
      'octagon_alert': 'octagon_exclamation_point',
    };
    for (final entry in aliases.entries) {
      final icon = lookupLucideIcon(entry.value);
      expect(icon, isNotNull, reason: entry.value);
      expect(lookupLucideIcon(entry.key), icon, reason: entry.key);
    }
  });

  testWidgets('size picker toggles the aspect lock', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SoftSaaSSizePickerInspector(
            width: 120,
            height: 80,
            onChanged: (_, _) {},
          ),
        ),
      ),
    );
    await tester.tap(find.byIcon(LucideIcons.link_broken));
    await tester.pumpAndSettle();
    expect(find.byIcon(LucideIcons.link), findsOneWidget);
  });

  testWidgets('bold button formats the selected Textf source', (tester) async {
    final controller = TextfEditingController()..text = 'hello';
    addTearDown(controller.dispose);
    controller.selection = const TextSelection(baseOffset: 0, extentOffset: 5);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SoftSaaSRichTextToolbar(controller: controller)),
      ),
    );
    await tester.tap(find.byIcon(LucideIcons.letter_b));
    await tester.pumpAndSettle();
    expect(controller.text, '**hello**');
  });
}
