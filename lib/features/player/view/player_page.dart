import 'package:flutter/material.dart';
import '../../../core/extensions/context_ext.dart';
import '../../../ui_kit/ui_kit.dart';
import '../../../utils/picsum.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});
  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  double v = .45;

  @override
  Widget build(BuildContext context) {
    final cs = context.colors;
    final cover = picsum(501);
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz_rounded)),
      ]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          children: [
            RoundedCard(
              padding: EdgeInsets.zero,
              child: AspectRatio(aspectRatio: 1, child: Ink.image(image: NetworkImage(cover), fit: BoxFit.cover)),
            ),
            const SizedBox(height: 16),
            Text('Timeless', style: context.text.headlineSmall),
            const SizedBox(height: 4),
            Text('The Weeknd, Playboi Carti', style: TextStyle(color: cs.onSurface.withOpacity(.72))),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                decoration: BoxDecoration(gradient: LinearGradient(colors: [cs.primary.withOpacity(.25), cs.primary.withOpacity(.08)])),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Slider(
                  value: v,
                  onChanged: (x) => setState(() => v = x),
                  activeColor: cs.primary,
                  inactiveColor: cs.onSurface.withOpacity(.25),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('02:03', style: TextStyle(color: cs.onSurface.withOpacity(.7))),
              Text('04:16', style: TextStyle(color: cs.onSurface.withOpacity(.7))),
            ]),
            const SizedBox(height: 16),
            const PlayerControls(),
            const Spacer(),
            RoundedCard(
              padding: EdgeInsets.zero,
              child: Column(children: List.generate(3, (i) => ListTile(
                leading: const Icon(Icons.queue_music_rounded),
                title: Text('Up next #${i + 1}'),
                trailing: const Icon(Icons.more_horiz_rounded),
              ))),
            ),
          ],
        ),
      ),
    );
  }
}
