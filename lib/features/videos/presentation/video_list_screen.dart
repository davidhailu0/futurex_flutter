import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers.dart';
import '../../../widgets/video_card.dart';

final videosFutureProvider = FutureProvider.family((
  ref,
  ({String? search, String? category}) params,
) async {
  return ref
      .read(videoRepoProvider)
      .list(search: params.search, category: params.category);
});

class VideoListScreen extends ConsumerWidget {
  const VideoListScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncVideos = ref.watch(
      videosFutureProvider((search: null, category: null)),
    );
    return asyncVideos.when(
      data: (videos) => ListView.builder(
        itemCount: videos.length,
        itemBuilder: (_, i) => VideoCard(video: videos[i]),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Failed to load videos')),
    );
  }
}
