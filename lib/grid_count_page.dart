import 'package:flutter/material.dart';
import 'plant_card_component.dart';

class GridCountPage extends StatelessWidget {
  const GridCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Best Seller (Count)')),
      body: GridView.count(
        crossAxisCount: 2, // Layout 2 kolom yang rapi
        padding: const EdgeInsets.all(15),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: List.generate(
          6,
          (i) => PlantCardComponent(
            name: 'Monstera $i',
            price: 'Rp ${50 + i}rb',
            themeColor: Colors.teal,
          ),
        ),
      ),
    );
  }
}
