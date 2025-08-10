class CarouselItem {
  final String image;
  final String? title;
  final String? description;
  final String? actionUrl;

  CarouselItem({
    required this.image,
    this.title,
    this.description,
    this.actionUrl,
  });

  factory CarouselItem.fromJson(Map<String, dynamic> json) {
    return CarouselItem(
      image: json['image'],
      title: json['title'],
      description: json['description'],
      actionUrl: json['actionUrl'],
    );
  }
}