import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:copy8/recipedetailspage.dart';
import 'cutome/customecards2.dart';
import 'favoritesprovider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Provider.of<FavoritesProvider>(context).favorites;
    return Scaffold(
      //appBar: AppBar(title: const Text('Favorites')),
      body: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final recipe = favorites[index];
          return FoodCard(
            imagePath: recipe['image'],
            title: recipe['name'],
            subtitle: recipe['description'],
            onTitlePressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailsPage(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
