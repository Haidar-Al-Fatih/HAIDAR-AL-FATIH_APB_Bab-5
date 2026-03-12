import 'package:flutter/material.dart';
import 'plant_card_component.dart';

class GridBuilderPage extends StatelessWidget {
  const GridBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Plants (Builder)')),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: 50, // Simulasi data banyak
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 kolom kecil-kecil
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemBuilder: (context, index) => PlantCardComponent(
          name: 'Plant #$index',
          price: 'Rp 35rb',
          themeColor: Colors.green,
        ),
      ),
    );
  }
}
