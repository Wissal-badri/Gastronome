class Recipe {
  final String name;
  final String country;
  final String category;
  final String desc;
  final String? image;
  final String fullRecipe;

  const Recipe({
    required this.name,
    required this.country,
    required this.category,
    required this.desc,
    this.image,
    required this.fullRecipe,
  });

  bool get hasImage => image != null && image!.isNotEmpty;

  factory Recipe.fromJson(
    Map<String, dynamic> json, {
    required String country,
  }) {
    final rawImage = (json['image'] as String?)?.trim();
    return Recipe(
      name: (json['name'] as String? ?? '').trim(),
      country: country,
      category: (json['category'] as String? ?? '').trim(),
      desc: (json['desc'] as String? ?? '').trim(),
      image: (rawImage != null && rawImage.isNotEmpty) ? rawImage : null,
      fullRecipe: (json['fullRecipe'] as String? ?? '').trim(),
    );
  }
}
