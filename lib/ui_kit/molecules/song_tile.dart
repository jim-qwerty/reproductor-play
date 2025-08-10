import 'package:flutter/material.dart';
import '../../core/extensions/context_ext.dart';

class SongTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SongTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(image, width: 52, height: 52, fit: BoxFit.cover),
      ),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: context.colors.onSurface.withOpacity(.7)),
      ),
      trailing: trailing ?? Icon(Icons.more_horiz_rounded, color: context.colors.onSurface.withOpacity(.9)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }
}
