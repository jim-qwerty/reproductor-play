import 'package:flutter/material.dart';
import '../../core/extensions/context_ext.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _circle(Icon(Icons.shuffle_rounded), cs),
        _circle(const Icon(Icons.skip_previous_rounded, size: 28), cs),
        Container(
          width: 74,
          height: 74,
          decoration: BoxDecoration(
            color: cs.primary,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: cs.primary.withOpacity(.35), blurRadius: 24)],
          ),
          child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 38),
        ),
        _circle(const Icon(Icons.skip_next_rounded, size: 28), cs),
        _circle(const Icon(Icons.volume_up_rounded), cs),
      ],
    );
  }

  Widget _circle(Widget child, ColorScheme cs) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(
        color: cs.surface,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24),
      ),
      child: Center(child: child),
    );
  }
}
