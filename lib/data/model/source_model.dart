class SourceModel {
  final String id;
  final String name;
  final String category;

  SourceModel({
    required this.id,
    required this.name,
    required this.category,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "Unknown Source",
      category: json['category'] ?? "general",
    );
  }
}