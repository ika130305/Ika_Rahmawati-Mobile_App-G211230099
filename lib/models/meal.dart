// lib/models/meal.dart

enum Complexity {
  simple,
  challenging,
  hard,
}

class Meal {
  final String id;
  final String title;
  final List<String> categories; // list of category ids
  final int duration;
  final String imageUrl;
  final Complexity complexity;

  const Meal({
    required this.id,
    required this.title,
    required this.categories,
    required this.duration,
    required this.imageUrl,
    required this.complexity,
  });
}
