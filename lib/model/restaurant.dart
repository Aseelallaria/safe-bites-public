import 'package:cloud_firestore/cloud_firestore.dart';

class Restaurant {
  final String name;
  final String image_url;
  final double rating;
  final double latitude;
  final double longitude;
  final String location_text;

  Restaurant({
    required this.name,
    required this.image_url,
    required this.rating,
    required this.latitude,
    required this.longitude,
    required this.location_text,
  });

  factory Restaurant.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Restaurant(
      name: data['name'] ?? '',
      image_url: data['image_url'] ?? '',
      rating: (data['rating'] as num).toDouble() ?? 0.0,
      latitude: (data['latitude'] as num).toDouble() ?? 0.0,
      longitude: (data['longitude'] as num).toDouble() ?? 0.0,
      location_text: data['location_text'] ?? 'amman',
    );
  }
}
