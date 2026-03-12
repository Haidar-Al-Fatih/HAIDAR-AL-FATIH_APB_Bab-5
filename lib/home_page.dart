import 'package:flutter/material.dart';
import 'grid_count_page.dart';
import 'grid_extent_page.dart';
import 'grid_builder_page.dart';
import 'grid_custom_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌿 EcoPlant Menu'),
        centerTitle: true,
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        // Membuat konten berada di tengah
        child: SingleChildScrollView(
          // Berjaga-jaga jika layar HP sangat kecil
          child: Column(
            mainAxisSize: MainAxisSize.min, // Mengkerut mengikuti konten
            children: [
              const Text(
                "Katalog Kategori",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // --- BOX UKURAN FIX ---
              SizedBox(
                height: 350, // Kita kunci tingginya 350 pixel
                width: 350, // Kita kunci lebarnya 350 pixel
                child: GridView.count(
                  physics:
                      const NeverScrollableScrollPhysics(), // Matikan scroll grid
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.0,
                  children: [
                    _buildMenuGrid(
                      context,
                      "Best Seller",
                      "Count",
                      const GridCountPage(),
                      Colors.teal,
                      Icons.star_rounded,
                    ),
                    _buildMenuGrid(
                      context,
                      "New Arrivals",
                      "Extent",
                      const GridExtentPage(),
                      Colors.lightGreen,
                      Icons.auto_awesome,
                    ),
                    _buildMenuGrid(
                      context,
                      "Collections",
                      "Builder",
                      const GridBuilderPage(),
                      Colors.green,
                      Icons.all_inclusive,
                    ),
                    _buildMenuGrid(
                      context,
                      "Offers",
                      "Custom",
                      const GridCustomPage(),
                      Colors.brown,
                      Icons.sell,
                    ),
                  ],
                ),
              ),

              // ----------------------
              const SizedBox(height: 20),
              const Text(
                "Tap untuk menjelajah",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuGrid(
    BuildContext context,
    String title,
    String subtitle,
    Widget page,
    Color color,
    IconData icon,
  ) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => page),
      ),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.5), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
