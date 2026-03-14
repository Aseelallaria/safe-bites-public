import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'cutome/customestorecard.dart';
import 'model/stores.dart';
import 'storemap.dart';

class StoreListScreen extends StatelessWidget {
  const StoreListScreen({super.key});
  void _goToMap(BuildContext context, Store store) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StoreMapPage(store: store),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stores')),
      body: StreamBuilder<QuerySnapshot>(////////////////real time / dynamic list
        stream: FirebaseFirestore.instance.collection('stores').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final docs = snapshot.data!.docs;
          final stores = docs.map((doc) => Store.fromFirestore(doc)).toList();
          return ListView.builder(
            itemCount: stores.length,
            itemBuilder: (context, index) {
              return StoreCard(
                store: stores[index],
                onMapPressed: () => _goToMap(context, stores[index]),
              );
            },
          );
        },
      ),
    );
  }
}