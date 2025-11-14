import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'search_page.dart';
import 'product.dart';
import 'favorite_page.dart';
import 'about_page.dart';

const Color greenColor = Color(0xFF8BC34A);

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Product> products = [
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/38fd479cbc9b64bb227fbe42d60e7f80', // Gambar placeholder
      title: 'Sabun Organik Lidah Buaya',
      description: 'Sabun Organik Lidah Buaya',
      price: 'Rp 45.000',
    ),
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/3d7fcebfae9c8f2a8788d307a7a9f4e4',
      title: 'Botol Minum Bambu',
      description: 'Botol Minum Bambu',
      price: 'Rp 120.000',
    ),
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/c7caf8d3c21db9e4eed1badbeebc5a76',
      title: 'Sikat Gigi Bambu Ramah Lingkungan',
      description: 'Sikat Gigi Bambu Ramah Lingkungan',
      price: 'Rp 25.000',
    ),
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/8b7745741cf050de9a22011a38f66b50',
      title: 'Tas Belanja Katun Organik',
      description: 'Tas Belanja Katun Organik',
      price: 'Rp 75.000',
    ),
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/00f5c5d8418df40c4ae3cd854d9d0b84',
      title: 'Lilin Aromaterapi Kedelai',
      description: 'Lilin Aromaterapi Kedelai',
      price: 'Rp 90.000',
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) { // Cari
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePageWithSearch()),
      );
    } else if (index == 2) { // Favorit
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FavoritePage()),
      );
    } else if (index == 3) { // Profil
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AboutPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar custom
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 80,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(Icons.eco, color: greenColor, size: 32),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () {
                // TODO: Implement search
              },
              icon: Icon(Icons.search, color: Colors.black),
            ),
            IconButton(
              onPressed: () {
                // TODO: Implement cart
              },
              icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            ),
          ],
        ),
      ),

      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar produk
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    product.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 150,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 150,
                        color: Colors.grey.shade200,
                        child: Icon(Icons.broken_image, size: 60, color: Colors.grey),
                      );
                    },
                  ),
                ),
                SizedBox(height: 12),

                // Judul produk (bold)
                Text(
                  product.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),

                // Deskripsi produk
                Text(
                  product.description,
                  style: TextStyle(color: Colors.black87),
                ),
                SizedBox(height: 4),

                // Harga dengan warna hijau
                Text(
                  product.price,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: greenColor,
                  ),
                ),
                SizedBox(height: 8),

                // Tombol Lihat Detail
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailProductPage(
                            imageUrl: product.imageUrl,
                            title: product.title,
                            price: product.price,
                            description: product.description,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: greenColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Lihat Detail',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: greenColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            label: 'Cari',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}