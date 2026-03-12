import 'package:flutter/material.dart';
import 'plant_card_component.dart';

class GridExtentPage extends StatelessWidget {
  const GridExtentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Arrivals (Extent)')),
      body: GridView.extent(
        maxCrossAxisExtent:
            150, // Otomatis menyesuaikan layar (misal di Tablet jadi banyak kolom)
        padding: const EdgeInsets.all(15),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: List.generate(
          8,
          (i) => PlantCardComponent(
            name: 'Succulent $i',
            price: 'Rp ${20 + i}rb',
            themeColor: Colors.lightGreen,
          ),
        ),
      ),
    );
  }
}
