import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onTap,
    required this.onFavorite,
  });

  // Affiche les infos dans une fenêtre coulissante
  void _showQuickSheet(BuildContext context, String title, List<String> items, Color color) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.4,
        maxChildSize: 0.8,
        expand: false,
        builder: (_, controller) => Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            controller: controller,
            children: [
              Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
              const Divider(thickness: 2),
              ...items.map((item) => ListTile(
                leading: Icon(Icons.circle, size: 10, color: color),
                title: Text(item),
              )),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          // Image cliquable
          InkWell(
            onTap: onTap,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.asset(recipe.image, height: 170, width: double.infinity, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(recipe.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                // --- BARRE DE BOUTONS ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Favoris
                    IconButton(
                      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.pink),
                      onPressed: onFavorite,
                    ),
                    // Bouton Ingrédients (Panier)
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined, color: Colors.orange),
                      onPressed: () => _showQuickSheet(context, "Ingrédients", recipe.ingredients, Colors.orange),
                    ),
                    // Bouton Préparation (Toque)
                    IconButton(
                      icon: const Icon(Icons.menu_book_outlined, color: Colors.blue),
                      onPressed: () => _showQuickSheet(context, "Préparation", recipe.preparation, Colors.blue),
                    ),
                    // Badge Durée
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.timer_outlined, size: 16, color: Colors.green),
                          const SizedBox(width: 4),
                          Text(recipe.duration, style: const TextStyle(fontSize: 12, color: Colors.green, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}