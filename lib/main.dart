// File: lib/main.dart
// Simple Flutter app implementing "MyShop Mini" as required by the UTS soal.
// Copy this file into a new Flutter project's lib/main.dart and run `flutter run`.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const HomeScreen(),
    );
  }
}

// --- Models ---
class Category {
  final String name;
  final IconData icon;
  final Color color;

  Category({required this.name, required this.icon, required this.color});
}

class Product {
  final String name;
  final int price; 
  final IconData icon;
  final String categoryName;

  Product({required this.name, required this.price, required this.icon, required this.categoryName});
}

final List<Category> sampleCategories = [
  Category(name: 'Makanan', icon: Icons.fastfood, color: Colors.orange),
  Category(name: 'Minuman', icon: Icons.local_drink, color: Colors.blueAccent),
  Category(name: 'Elektronik', icon: Icons.devices, color: Colors.grey),
];

final List<Product> sampleProducts = [
  // Makanan (expanded)
  Product(name: 'Nasi Goreng', price: 20000, icon: Icons.food_bank, categoryName: 'Makanan'),
  Product(name: 'Mie Ayam', price: 15000, icon: Icons.ramen_dining, categoryName: 'Makanan'),
  Product(name: 'Bakso', price: 18000, icon: Icons.set_meal, categoryName: 'Makanan'),
  Product(name: 'Sate Ayam', price: 25000, icon: Icons.restaurant, categoryName: 'Makanan'),
  Product(name: 'Ayam Geprek', price: 20000, icon: Icons.local_dining, categoryName: 'Makanan'),
  Product(name: 'Seblak', price: 15000, icon: Icons.local_pizza, categoryName: 'Makanan'),
  // Minuman (expanded)
  Product(name: 'Es Teh', price: 7000, icon: Icons.icecream, categoryName: 'Minuman'),
  Product(name: 'Kopi', price: 12000, icon: Icons.coffee, categoryName: 'Minuman'),
  Product(name: 'Jus Jeruk', price: 13000, icon: Icons.local_cafe, categoryName: 'Minuman'),
  Product(name: 'Matcha', price: 18000, icon: Icons.local_drink, categoryName: 'Minuman'),
  Product(name: 'Milkshake', price: 19000, icon: Icons.blender, categoryName: 'Minuman'),
  Product(name: 'Lemon Tea', price: 10000, icon: Icons.local_bar, categoryName: 'Minuman'),
  // Elektronik (expanded)
  Product(name: 'Headset', price: 250000, icon: Icons.headset, categoryName: 'Elektronik'),
  Product(name: 'Smartphone', price: 2500000, icon: Icons.smartphone, categoryName: 'Elektronik'),
  Product(name: 'Mouse', price: 120000, icon: Icons.mouse, categoryName: 'Elektronik'),
  Product(name: 'Keyboard', price: 230000, icon: Icons.keyboard, categoryName: 'Elektronik'),
  Product(name: 'Laptop', price: 6500000, icon: Icons.laptop, categoryName: 'Elektronik'),
  Product(name: 'Speaker', price: 300000, icon: Icons.speaker, categoryName: 'Elektronik'),
  // Makanan
  Product(name: 'Nasi Goreng', price: 20000, icon: Icons.food_bank, categoryName: 'Makanan'),
  Product(name: 'Mie Ayam', price: 15000, icon: Icons.ramen_dining, categoryName: 'Makanan'),
  Product(name: 'Bakso', price: 18000, icon: Icons.set_meal, categoryName: 'Makanan'),
  // Minuman
  Product(name: 'Es Teh', price: 7000, icon: Icons.icecream, categoryName: 'Minuman'),
  Product(name: 'Kopi', price: 12000, icon: Icons.coffee, categoryName: 'Minuman'),
  Product(name: 'Jus Jeruk', price: 13000, icon: Icons.local_cafe, categoryName: 'Minuman'),
  // Elektronik
  Product(name: 'Headset', price: 250000, icon: Icons.headset, categoryName: 'Elektronik'),
  Product(name: 'Smartphone', price: 2500000, icon: Icons.smartphone, categoryName: 'Elektronik'),
  Product(name: 'Mouse', price: 120000, icon: Icons.mouse, categoryName: 'Elektronik'),
];

// --- Screens ---

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyShop Mini')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MyShop Mini',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Row of 3 category cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: sampleCategories.map((cat) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      // Navigate to ProductListScreen with selected category
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(selectedCategory: cat),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(cat.icon, size: 36, color: cat.color),
                            const SizedBox(height: 8),
                            Text(cat.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text('Kategori lain', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            // A simple list to show more categories (optional)
            Expanded(
              child: ListView(
                children: sampleCategories.map((c) => ListTile(leading: Icon(c.icon), title: Text(c.name))).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  final Category selectedCategory;
  const ProductListScreen({super.key, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    final products = sampleProducts.where((p) => p.categoryName == selectedCategory.name).toList();

    return Scaffold(
      appBar: AppBar(title: Text(selectedCategory.name)),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(selectedCategory.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.4,
                // improved spacing & card layout
                children: products.map((product) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(product: product),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      // elevation removed here to avoid duplication
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 8),
                            Icon(product.icon, size: 48),
                            const SizedBox(height: 12),
                            Text(product.name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                            const Spacer(),
                            Text('Rp ${product.price}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(product.icon, size: 96),
            const SizedBox(height: 20),
            Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Rp ${product.price}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
  --- Widget list dan fungsi ---
  (Tuliskan ini di laporan UTS sesuai permintaan soal)

  - MaterialApp: root app widget yang menyediakan tema, routing, dan navigator.
  - Scaffold: struktur dasar halaman (appBar, body, floatingActionButton, dll).
  - AppBar: bar judul pada tiap screen.
  - Column: menata widget secara vertikal.
  - Row: menata widget secara horizontal.
  - Card: kartu tampilan yang memiliki elevation.
  - GestureDetector: menangkap gesture seperti onTap pada Card (digunakan untuk navigasi ketika kategori/product ditekan).
  - Navigator / MaterialPageRoute: melakukan navigasi antar screen dan meneruskan data (selectedCategory/productData).
  - GridView.count: menampilkan daftar produk dalam bentuk grid 2 kolom.
  - ListView: menampilkan daftar vertikal (digunakan untuk contoh kategori list di HomeScreen).
  - Icon: menampilkan ikon (digunakan untuk ikon kategori dan produk).
  - Text: menampilkan teks (judul, nama produk, harga).
  - ElevatedButton: tombol untuk aksi (contoh tombol kembali di ProductDetailScreen).
  - SizedBox / Padding: memberi ruang / jarak antar widget.
  - Expanded / Spacer: mengatur ukuran anak agar mengisi ruang yang tersedia.

  Fungsi singkat tiap widget sudah dijelaskan di atas — sertakan ini pada laporan UTS jika diminta.
*/
