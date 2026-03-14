import 'package:flutter/material.dart';

class Customegategories extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const Customegategories({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color = const Color.fromARGB(255, 249, 219, 192),
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Color.fromARGB(255, 249, 219, 192),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      height: 100,
      minWidth: 120,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35,  ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              //color: Color.fromARGB(255, 255, 176, 181),
            ),
          ),
        ],
      ),
    );
  }
}
