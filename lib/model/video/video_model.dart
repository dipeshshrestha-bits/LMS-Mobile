class Video {
  final List<VideoItem> items;

  Video({required this.items});

  factory Video.fromJson(dynamic json) {
    if (json == null) return Video(items: []);
    if (json is List) {
      return Video(items: json.map((v) => VideoItem.fromJson(v)).toList());
    } else if (json is Map<String, dynamic>) {
      return Video(
        items: json.values.map((v) => VideoItem.fromJson(v)).toList(),
      );
    }
    return Video(items: []);
  }
}

class VideoItem {
  final int? id;
  final String? title;
  final String? type;
  final String? description;
  final String? filePath;

  VideoItem({
    this.id,
    this.title,
    this.type,
    this.description,
    this.filePath,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      id: json["id"],
      title: json["title"],
      type: json["type"],
      description: json["description"],
      filePath: json["file_path"],
    );
  }
}
