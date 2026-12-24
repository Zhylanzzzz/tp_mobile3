class Food {
  final String name;
  final String image;
  final int price;
  final String category;
  final String description;
  final List<String> ingredients;
  final double rating;
  final String spicyLevel;

  Food({
    required this.name,
    required this.image,
    required this.price,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.rating,
    required this.spicyLevel,
  });
}