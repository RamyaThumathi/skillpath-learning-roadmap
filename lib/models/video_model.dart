class VideoModel {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  final String channelName;
  final int views;
  final double rating;
  final String publishTime;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.channelName,
    required this.views,
    required this.rating,
    required this.publishTime,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? 'Untitled Video',
      description: json['description'] ?? 'No description available',
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      channelName: json['channelName'] ?? 'Unknown Channel',
      views: (json['views'] ?? 0) as int,
      rating: (json['rating'] ?? 4.5).toDouble(),
      publishTime: json['publishTime'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'channelName': channelName,
      'views': views,
      'rating': rating,
      'publishTime': publishTime,
    };
  }
}
