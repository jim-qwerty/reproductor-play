import 'package:flutter/material.dart';
import '../../../core/extensions/context_ext.dart';
import '../../../ui_kit/ui_kit.dart';
import '../../../utils/picsum.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(pinned: true, backgroundColor: Colors.transparent, title: Text('Library', style: context.text.headlineSmall)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          sliver: SliverList.list(children: [
            Text('Liked playlists', style: context.text.titleMedium),
            const SizedBox(height: 8),
            RoundedCard(
              padding: EdgeInsets.zero,
              child: SongTile(
                title: 'The Weeknd - Hurry Up Tomorrow',
                subtitle: 'Playlist',
                image: picsum(200),
                trailing: const Icon(Icons.more_horiz_rounded),
              ),
            ),
          ]),
        ),
      ],
    );
  }
}
