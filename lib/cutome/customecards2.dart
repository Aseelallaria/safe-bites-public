
import 'package:copy8/recipedetailspage.dart';
import 'package:flutter/material.dart';

class FoodCard extends StatelessWidget {/////////cookbook custom cards
  final String imagePath;
  final String title;
  final String subtitle;
  final VoidCallback? onTitlePressed;

  const FoodCard({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.onTitlePressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 7,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(imagePath, height: 140, width: double.infinity, fit: BoxFit.cover,),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton(
                  onPressed:onTitlePressed,
                  child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color.fromARGB(255, 0, 0, 0),),),
                ),
                Text(subtitle, style: TextStyle(color: Colors.grey[700]),),
                const SizedBox(height: 2),
              ],
            ),
          )
        ],
      ),
    );
  }
}
