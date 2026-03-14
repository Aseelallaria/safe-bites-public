import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class FavoritesProvider with ChangeNotifier {
  List<Map<String, dynamic>> _favorites = [];
  List<Map<String, dynamic>> get favorites => _favorites;

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> loadFavorites() async {
    final user = _auth.currentUser;
    if (user == null) return;
    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .get();
    _favorites = snapshot.docs.map((doc) => doc.data()).toList();
    notifyListeners();
  }
  Future<void> addFavorite(Map<String, dynamic> recipe) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(recipe['id'])
        .set(recipe);
    _favorites.add(recipe);
    notifyListeners();
  }
  Future<void> removeFavorite(String id) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(id)
        .delete();
    _favorites.removeWhere((item) => item['id'] == id);
    notifyListeners();
  }
  bool isFavorite(String id) {
    return _favorites.any((item) => item['id'] == id);
  }
}
