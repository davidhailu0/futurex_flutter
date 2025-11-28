// lib/widgets/video_card.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/videos/domain/video.dart';

class VideoCard extends StatelessWidget {
  final Video video;
  const VideoCard({super.key, required this.video});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        'https://img.youtube.com/vi/${video.youtubeId}/0.jpg',
        width: 100,
        fit: BoxFit.cover,
      ),
      title: Text(video.title),
      subtitle: Text(video.category ?? 'Uncategorized'),
      onTap: () => context.go('/video/${video.id}'),
    );
  }
}
