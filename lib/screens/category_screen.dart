import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../data/recipe_data.dart';
import 'recipe_detail_screen.dart';

class CategoryRecipesScreen extends StatelessWidget {
  final String category;

  const CategoryRecipesScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Recipe> recipes = allRecipes.where((r) => r.category == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: recipes.isEmpty
          ? const Center(child: Text("Aucune recette dans cette catégorie"))
          : ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (ctx, index) {
          final recipe = recipes[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(recipe.image),
              backgroundColor: Colors.pink[50],
            ),
            title: Text(recipe.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(recipe.duration),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.pink),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (ctx) => RecipeDetailScreen(recipe: recipe), // ✅ Corrigé : R et D majuscules
                ),
              );
            },
          );
        },
      ),
    );
  }
}