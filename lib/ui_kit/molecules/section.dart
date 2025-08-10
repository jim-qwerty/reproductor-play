import 'package:flutter/material.dart';
import '../../core/extensions/context_ext.dart';
import '../atoms/rounded_card.dart';

class Section extends StatelessWidget {
  final String title;
  final Widget child;
  const Section({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.titleMedium),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
