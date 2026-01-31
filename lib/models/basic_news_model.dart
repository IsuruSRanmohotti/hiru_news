class BasicNewsModel {
  String id;
  String headline;
  String url;
  String thumbnail;
  String summery;
  String category;
  DateTime timestamp;
  List<String> images;
  String fullText;

  BasicNewsModel({
    required this.id,
    required this.headline,
    required this.summery,
    required this.thumbnail,
    required this.url,
    required this.category,
    required this.timestamp,
    required this.images,
    required this.fullText,
  });

  factory BasicNewsModel.fromMap(Map<String, dynamic> map) {
    List<String> images = [];
    if (map['images'] != null) {
      images = (map['images'] as List<dynamic>)
          .map((e) => e['url'] as String)
          .toList();
    }

    return BasicNewsModel(
      id: map['id'],
      fullText: map['fullText'] ?? '',
      headline: map['headline'],
      summery: map['summary'],
      thumbnail: map['thumbnail'],
      url: map['url'],
      category: map['category'],
      timestamp: DateTime.parse(map['timestamp']),
      images: images,
    );
  }
}
