class Recipe {
  final String id;
  final String title;
  final String description;
  final String category;
  final String image;
  final List<String> ingredients;
  final List<String> preparation;
  final String duration;
  final String importance;
  final String healthBenefit; // ✅ Nouveau champ pour les bienfaits santé
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.image,
    required this.ingredients,
    required this.preparation,
    required this.duration,
    required this.importance,
    required this.healthBenefit, // ✅ Obligatoire pour chaque recette
    this.isFavorite = false,
  });
}