import 'package:flutter/material.dart';
import '../../../core/extensions/context_ext.dart';
import '../../../ui_kit/ui_kit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cs = context.colors;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        RoundedCard(child: Row(children: [
          const Icon(Icons.palette_rounded),
          const SizedBox(width: 12),
          const Expanded(child: Text('Theme')),
          Switch(value: true, onChanged: (_) {}, activeColor: cs.primary),
        ])),
        const SizedBox(height: 12),
        const RoundedCard(child: ListTile(leading: Icon(Icons.info_outline_rounded), title: Text('About Musify UI (demo)'))),
      ],
    );
  }
}
