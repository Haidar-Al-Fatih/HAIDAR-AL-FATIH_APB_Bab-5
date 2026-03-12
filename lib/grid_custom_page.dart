import 'package:flutter/material.dart';
import 'plant_card_component.dart';

class GridCustomPage extends StatelessWidget {
  const GridCustomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Special Offers (Custom)')),
      body: GridView.custom(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1, // Full width per item
          childAspectRatio: 4, // Item memanjang horizontal
          mainAxisSpacing: 10,
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          (context, index) => PlantCardComponent(
            name: 'Limited Cactus v$index',
            price: 'Rp 150rb',
            themeColor: Colors.brown,
          ),
          childCount: 5,
        ),
      ),
    );
  }
}
