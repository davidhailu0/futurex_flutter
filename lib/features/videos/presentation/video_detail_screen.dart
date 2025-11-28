import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../domain/video.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers.dart';

final videoByIdProvider = FutureProvider.family<Video?, int>((ref, id) async {
  final all = await ref.read(videoRepoProvider).list();
  try {
    return all.firstWhere((v) => v.id == id);
  } catch (e) {
    return null;
  }
});

class VideoDetailScreen extends ConsumerWidget {
  final int videoId;
  const VideoDetailScreen({super.key, required this.videoId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncVideo = ref.watch(videoByIdProvider(videoId));
    return asyncVideo.when(
      data: (video) {
        if (video == null) {
          return const Scaffold(body: Center(child: Text('Not found')));
        }
        final controller = YoutubePlayerController(
          initialVideoId: video.youtubeId,
          flags: const YoutubePlayerFlags(autoPlay: false),
        );
        return Scaffold(
          appBar: AppBar(title: Text(video.title)),
          body: YoutubePlayer(
            controller: controller,
            showVideoProgressIndicator: true,
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          const Scaffold(body: Center(child: Text('Error loading video'))),
    );
  }
}
