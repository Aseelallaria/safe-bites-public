import 'package:copy8/restaurantmap.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'cutome/customerestaurantcard.dart';
import 'model/restaurant.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({Key? key}) : super(key: key);

  void _goToMap(BuildContext context, Restaurant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantMapPage(restaurant: restaurant),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('restaurants and bakeries')),
      body: StreamBuilder<QuerySnapshot>(///////real time / dynamic list
        stream: FirebaseFirestore.instance.collection('restaurants').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          final docs = snapshot.data!.docs;
          final restaurants = docs.map((doc) => Restaurant.fromFirestore(doc)).toList();
          return ListView.builder(
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final restaurant = restaurants[index];
              return RestaurantCard(
                restaurant: restaurant,
                onMapPressed: () => _goToMap(context, restaurant),
              );
            },
          );
        },
      ),
    );
  }
}
