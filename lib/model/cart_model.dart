class CartModel {
  final String image;
  final String title;
  final String subtitle;
  final double price;
  CartModel({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
  });
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      image: json['image'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      price: (json['price'] as num).toDouble(), 
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'title': title,
      'subtitle': subtitle,
      'price': price,
    };
  }
}
