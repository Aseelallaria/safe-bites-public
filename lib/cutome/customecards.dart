import 'package:flutter/material.dart';

class SimpleCard extends StatelessWidget {
  final Widget image;
  final String title;
  final String subtitle;

  const SimpleCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 211, 214),
        borderRadius: BorderRadius.circular(11),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [image, SizedBox(height: 13),
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'Alice',fontSize: 16)),
          SizedBox(height: 5),
          Text(subtitle,
              style: TextStyle(color: Colors.grey[800],fontFamily: 'Alice')),
        ],
      ),
    );
  }
}
