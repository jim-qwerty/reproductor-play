import 'package:flutter/material.dart';
import '../../../core/extensions/context_ext.dart';
import '../../../ui_kit/ui_kit.dart';
import '../../../demo/demo_data.dart';
import '../../../utils/picsum.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: Colors.transparent,
          title: Row(
            children: [
              Text('Musify.', style: context.text.headlineSmall?.copyWith(color: context.colors.primary)),
              const Spacer(),
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz_rounded)),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          sliver: SliverList.list(children: [
            Section(
              title: 'Suggested artists',
              child: SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (_, i) => _ArtistBubble(name: demoArtists[i % demoArtists.length], image: picsum(i + 90)),
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: 8,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Recommended for you', style: context.text.titleLarge),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.play_circle_fill_rounded)),
              ],
            ),
            const SizedBox(height: 8),
            RoundedCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: List.generate(6, (i) {
                  final s = demoSongs[i % demoSongs.length];
                  return SongTile(title: s.title, subtitle: s.artist, image: picsum(i + 10));
                }),
              ),
            ),
          ]),
        ),
      ],
    );
  }
}

class _ArtistBubble extends StatelessWidget {
  final String name, image;
  const _ArtistBubble({required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 86, height: 86,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24),
          image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
        ),
      ),
      const SizedBox(height: 8),
      SizedBox(width: 86, child: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center)),
    ]);
  }
}
