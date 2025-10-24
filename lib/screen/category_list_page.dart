import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart'; // library iconsax untuk ikon tambahan

class CategoryListPage extends StatelessWidget {
  const CategoryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    const greenColor = Color.fromARGB(255, 255, 255, 255); 

    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.local_florist, 'label': "Vegetables", 'color': const Color(0xFFD8F5C5)},
      {'icon': Icons.apple, 'label': "Fruits", 'color': const Color(0xFFFFE2D1)},
      {'icon': Icons.local_drink, 'label': "Beverages", 'color': const Color(0xFFFFF0CC)},
      {'icon': Icons.store, 'label': "Grocery", 'color': const Color(0xFFDCEBFF)},
      {'icon': Icons.oil_barrel, 'label': "Edible oil", 'color': const Color(0xFFD8F5F1)},
      {'icon': Icons.home, 'label': "Household", 'color': const Color(0xFFFFDCEB)},
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255), 
      body: Column(
        children: [
          // custom AppBar untuk judul "Categories" dan navigasi
          Container(
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 10),
            color: greenColor, 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // tombol kembali untuk navigasi ke halaman sebelumnya.
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 0, 0, 0), size: 28),
                ),
                // judul halaman "Categories".
                const Text(
                  "Categories",
                  style: TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Iconsax.setting_4, color: const Color.fromARGB(255, 0, 0, 0), size: 28),
              ],
            ),
          ),

          // bagian yang menampilkan daftar kategori dalam bentuk grid
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, 
                  crossAxisSpacing: 15, 
                  mainAxisSpacing: 15, 
                  childAspectRatio: 1.0, 
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryGridItem(
                    icon: categories[index]['icon'],
                    label: categories[index]['label'],
                    color: categories[index]['color'],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryGridItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const CategoryGridItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("Category $label tapped!");
        // saat item diklik, bisa ditambahkan navigasi ke halaman produk kategori.
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15), 
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 5,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: color, 
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.black54), 
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}