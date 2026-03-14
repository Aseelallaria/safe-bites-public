
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../cutome/customecards2.dart';
import 'recipedetailspage.dart';

class Cookbook extends StatefulWidget {
  const Cookbook({Key? key}) : super(key: key);
  @override
  State<Cookbook> createState() => _CookbookState();
}

class _CookbookState extends State<Cookbook> {
  List<Map<String, dynamic>> recipes = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    fetchRecipes();
  }

  Future<void> fetchRecipes() async {
    final snapshot = await FirebaseFirestore.instance.collection('recipes').get();
    setState(() {
      recipes = snapshot.docs
          .map((doc) => doc.data())
          .where((data) =>
          data.containsKey('name') &&
          data.containsKey('description') &&
          data.containsKey('image'))
          .toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('CookBook📖')],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RecipeDetailsPage(recipe: recipe),
                    ),
                  );
                },
                child: FoodCard(
                  imagePath: recipe['image'] ?? '',
                  title: recipe['name'] ?? '',
                  subtitle: recipe['description'] ?? '',
                  onTitlePressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => RecipeDetailsPage(recipe: recipe),),);
                  },
                ),
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
