import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import '../data/recipe_data.dart';
import '../widgets/recipe_card.dart';
import '../providers/favorite_provider.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String currentCategory = "main_dishes";
  String searchQuery = "";

  void selectCategory(String category) {
    setState(() {
      currentCategory = category;
      searchQuery = "";
    });
    Navigator.pop(context);
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }

  void _showDesignerProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.pink,
              backgroundImage: AssetImage('assets/savio.jpeg'),
            ),
            const SizedBox(height: 15),
            const Text(
              "Savio OUEDRAOGO",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              "designer_subtitle".tr(), // ✅ Traduit : "Développeur Flutter"
              style: const TextStyle(color: Colors.grey, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const Divider(height: 30),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text("+226 64 14 45 41"),
              onTap: () => _launchURL("tel:+22664144541"),
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.blue),
              title: const Text("saveurdufaso@gmail.com"),
              onTap: () => _launchURL("mailto:ouedraogodominiquesavio@gmail.com"),
            ),
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.red),
              title: Text("ouagadougou_burkina-faso, "
                  "Un étudiant de l'université Thomas Sankara en licence trois informatique".tr()), // ✅ Traduit : "Ouagadougou, Burkina Faso"
              onTap: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("close".tr(), style: const TextStyle(color: Colors.pink)), // ✅ Traduit
          )
        ],
      ),
    );
  }

  // Cette fonction assure que le filtrage marche peu importe la langue
  String _getDbCategory(String key) {
    switch (key) {
      case "starters": return "Entrées";
      case "main_dishes": return "Plats principaux";
      case "desserts": return "Desserts";
      default: return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final favProv = Provider.of<FavoriteProvider>(context);

    List<Recipe> filtered;
    if (currentCategory == "favorites") {
      filtered = allRecipes.where((r) => favProv.isFavorite(r.id)).toList();
    } else {
      filtered = allRecipes.where((r) => r.category == _getDbCategory(currentCategory)).toList();
    }

    // Filtrage par recherche
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((r) => r.title.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (value) => setState(() => searchQuery = value),
          decoration: InputDecoration(
            hintText: "search_hint".tr(),
            hintStyle: const TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.pink),
              child: Center(
                child: Text(
                  "app_title".tr(),
                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.pink),
              title: Text("menu_favorites".tr()),
              selected: currentCategory == "favorites",
              onTap: () => selectCategory("favorites"),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.flatware, color: Colors.orange),
              title: Text("menu_starters".tr()),
              selected: currentCategory == "starters",
              onTap: () => selectCategory("starters"),
            ),
            ListTile(
              leading: const Icon(Icons.dinner_dining, color: Colors.brown),
              title: Text("menu_main".tr()),
              selected: currentCategory == "main_dishes",
              onTap: () => selectCategory("main_dishes"),
            ),
            ListTile(
              leading: const Icon(Icons.cake, color: Colors.purple),
              title: Text("menu_desserts".tr()),
              selected: currentCategory == "desserts",
              onTap: () => selectCategory("desserts"),
            ),
            const Spacer(),
            const Divider(),
            ExpansionTile(
              leading: const Icon(Icons.settings, color: Colors.blueGrey),
              title: Text("settings".tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _langButton(context, "FR", "fr"),
                      _langButton(context, "EN", "en"),
                      _langButton(context, "中文", "zh"),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.badge, color: Colors.pink),
                  title: Text("designer".tr()),
                  onTap: () => _showDesignerProfile(context),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      body: filtered.isEmpty
          ? Center(child: Text("no_results".tr()))
          : ListView.builder(
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final recipe = filtered[index];
          return RecipeCard(
            recipe: recipe,
            isFavorite: favProv.isFavorite(recipe.id),
            onFavorite: () => favProv.toggleFavorite(recipe.id),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
            ),
          );
        },
      ),
    );
  }

  Widget _langButton(BuildContext context, String label, String langCode) {
    bool isSelected = context.locale.languageCode == langCode;
    return InkWell(
      onTap: () async {
        await context.setLocale(Locale(langCode));
        setState(() {}); // ✅ Force le rafraîchissement de l'écran
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.pink : Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}