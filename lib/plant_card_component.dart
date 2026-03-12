import 'package:flutter/material.dart';

class PlantCardComponent extends StatelessWidget {
  final String name;
  final String price;
  final Color themeColor;

  const PlantCardComponent({
    super.key,
    required this.name,
    required this.price,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.eco, size: 40, color: themeColor),
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(price, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }
}
