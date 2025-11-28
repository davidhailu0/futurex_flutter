class Video {
  final int id;
  final int userId;
  final String title;
  final String? description;
  final String youtubeId;
  final String? category;
  final int? duration;

  Video({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.youtubeId,
    this.category,
    this.duration,
  });

  factory Video.fromJson(Map<String, dynamic> j) => Video(
    id: j['id'],
    userId: j['userId'],
    title: j['title'],
    description: j['description'],
    youtubeId: j['youtubeId'],
    category: j['category'],
    duration: j['duration'],
  );
}
