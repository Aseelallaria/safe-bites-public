
import 'package:copy8/cutome/customeproductscard.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class BrandListScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const BrandListScreen({
    Key? key,
    required this.categoryId,
    required this.categoryName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(' $categoryName')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('categories')
            .doc(categoryId)
            .collection('brands')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final brands = snapshot.data!.docs;

          return ListView.separated(
            itemCount: brands.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final brand = brands[index];
              return CustomProductCard(
                name: brand['name'],
                image_url: brand['image_url'],
              );
            },
          );
        },
      ),
    );
  }
}
