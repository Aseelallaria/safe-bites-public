import 'package:copy8/favoritesprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';/////////////////////provider

class RecipeDetailsPage extends StatelessWidget {
  final Map<String, dynamic> recipe;
  const RecipeDetailsPage({super.key, required this.recipe});
  @override

  Widget build(BuildContext context) {
    final ingredients = List<String>.from(recipe['ingredients'] ?? []);
    final steps = List<String>.from(recipe['steps'] ?? []);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(recipe['image'], width: double.infinity, height: 200, fit: BoxFit.cover,),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(recipe['name'] ?? '', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold,),),
                ),
                Consumer<FavoritesProvider>(
                  builder: (context, provider, _) {
                    final isFav = provider.isFavorite(recipe['id']);/////////provider
                    return IconButton(
                      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Color(0xffffa5c6): null,),
                      onPressed: () {
                        isFav
                            ? provider.removeFavorite(recipe['id'])
                            : provider.addFavorite(recipe);
                      },
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(recipe['description'] ?? '', style: const TextStyle(fontSize: 20, color: Colors.grey),),
            const SizedBox(height: 20),
            const Text('Ingredients:', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
            const SizedBox(height: 8),
            ...ingredients.map((item) => Text("- $item")).toList(),
            const SizedBox(height: 20),
            const Text('Steps:', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
            const SizedBox(height: 8),
            ...steps.asMap().entries.map(
                  (entry) => Text("${entry.key + 1}. ${entry.value}"),
            ),
          ],
        ),
      ),
    );
  }
}
