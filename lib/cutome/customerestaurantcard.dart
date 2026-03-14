import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../model/restaurant.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onMapPressed;

  const RestaurantCard({super.key, required this.restaurant, required this.onMapPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 100,
            padding: EdgeInsets.all(8),
            child: Image.network(
              restaurant.image_url,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              /*errorBuilder: (context, error, stackTrace) => Icon(Icons.error, size: 40),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator());
              },*/
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(4),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Review:'),

                      RatingBarIndicator(
                        rating: restaurant.rating,
                        itemBuilder: (context, _) => Icon(Icons.star, color: Colors.orange),
                        itemSize: 18,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          restaurant.location_text,
                          overflow: TextOverflow.visible,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: onMapPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffffc6ca),
                      shape: StadiumBorder(),
                    ), child: Text('View on map'),),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
