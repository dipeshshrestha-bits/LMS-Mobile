class Course {
    Course({
        required this.title,
        required this.slug,
        required this.thumbnail,
        required this.price,
        required this.highlightTag,
        required this.category,  
      
    });

    final String? title;
    final String? slug;
    final String? thumbnail;
    final String? price;
    final dynamic highlightTag;
    final String? category;

    factory Course.fromJson(Map<String, dynamic> json){ 
        return Course(
            title: json["title"],
            slug: json["slug"],
            thumbnail: json["thumbnail"],
            price: json["price"],
            highlightTag: json["highlight_tag"],
            category: json["category"],
        );
    }

    Map<String, dynamic> toJson() => {
        "title": title,
        "slug": slug,
        "thumbnail": thumbnail,
        "price": price,
        "highlight_tag": highlightTag,
        "category": category,
    };

}
