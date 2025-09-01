// This is the test model and it doesn't reflect the real implemetation of the fetching pdf

class Pdf {
  final List<PdfItem> items;

  Pdf({required this.items});

  factory Pdf.fromJson(dynamic json) {
    if (json == null) return Pdf(items: []);
    if (json is List) {
      return Pdf(items: json.map((v) => PdfItem.fromJson(v)).toList());
    } else if (json is Map<String, dynamic>) {
      return Pdf(
        items: json.values.map((v) => PdfItem.fromJson(v)).toList(),
      );
    }
    return Pdf(items: []);
  }
}

class PdfItem {
  final int? id;
  final String? title;
  final String? type;
  final String? description;
  final String? filePath;

  PdfItem({
    this.id,
    this.title,
    this.type,
    this.description,
    this.filePath,
  });

  factory PdfItem.fromJson(Map<String, dynamic> json) {
    return PdfItem(
      id: json["id"],
      title: json["title"],
      type: json["type"],
      description: json["description"],
      filePath: json["file_path"],
    );
  }
}
