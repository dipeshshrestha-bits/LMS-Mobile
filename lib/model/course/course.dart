class Course {
  int? status;
  Data? data;
  String? message;

  Course({this.status, this.data, this.message});

  Course.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  List<Courses>? courses;

  Data({this.courses});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(new Courses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.courses != null) {
      data['courses'] = this.courses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Courses {
  String? title;
  String? slug;
  String? thumbnail;
  String? price;
  Null highlightTag;
  String? category;

  Courses(
      {this.title,
      this.slug,
      this.thumbnail,
      this.price,
      this.highlightTag,
      this.category});

Courses.fromJson(Map<String, dynamic> json) {
  title = json['title'];
  slug = json['slug'];
  thumbnail = json['thumbnail'];
  price = json['price'];
  highlightTag = json['highlight_tag'];
  category = (json['category'] ?? '').trim().toLowerCase(); // normalize
}

  get id => null;

  get description => null;


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['slug'] = this.slug;
    data['thumbnail'] = this.thumbnail;
    data['price'] = this.price;
    data['highlight_tag'] = this.highlightTag;
    data['category'] = this.category;
    return data;
  }
}
