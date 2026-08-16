class Category {
  final String id;
  final String name;
  final String image;
  final String? description;

  const Category({
    required this.id,
    required this.name,
    required this.image,
    this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] ?? '',
      name: json['strCategory'] ?? '',
      image: json['strCategoryThumb'] ?? '',
      description: json['strCategoryDescription'],
    );
  }

  @override
  String toString() => 'Category(id: $id, name: $name)';
}