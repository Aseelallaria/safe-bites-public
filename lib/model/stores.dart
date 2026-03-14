import 'package:cloud_firestore/cloud_firestore.dart';

class Store {
  final String name;
  final String logo_url;
  final String link;
  final String location_text;
  final double latitude;
  final double longitude;

  Store({
    required this.name,
    required this.logo_url,
    required this.link,
    required this.location_text,
    required this.latitude,
    required this.longitude,
  });

  factory Store.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Store(
      name: data['name'] ?? '',
      logo_url: data['logo_url'] ?? '',
      link: data['link'] ?? '',
      location_text: data['location_text'] ?? '',
      latitude: (data['latitude'] as num).toDouble(),
      longitude: (data['longitude'] as num).toDouble(),
    );
  }
}
