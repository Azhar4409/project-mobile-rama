import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'home_page.dart';
import 'search_page.dart';
import 'about_page.dart';

const Color greenColor = Color(0xFF8BC34A);

class FavoritePage extends StatelessWidget {
  final List<Map<String, dynamic>> favoriteProducts = [
    {
      "imageUrl": "https://cf.shopee.co.id/file/e473f37bc4d22e8f354f9440721c1bb1_tn",
      "title": "Sabun Organik Lavender",
      "price": "Rp 45.000"
    },
    {
      "imageUrl": "https://cf.shopee.co.id/file/3d7fcebfae9c8f2a8788d307a7a9f4e4",
      "title": "Sikat Gigi Bambu Set",
      "price": "Rp 75.000"
    },
    {
      "imageUrl": "https://cf.shopee.co.id/file/8a0cb47e7d369cb70a502a436648d7d9",
      "title": "Pembersih Serbaguna",
      "price": "Rp 60.000"
    },
    {
      "imageUrl": "https://cf.shopee.co.id/file/282d5ad905e4646d2445a261057f60d6",
      "title": "Tas Belanja Daur Ulang",
      "price": "Rp 89.000"
    },
    {
      "imageUrl": "https://cf.shopee.co.id/file/3fbbd072b2eda08f2552074e1aa726c8",
      "title": "Lilin Kedelai Aromaterapi",
      "price": "Rp 120.000"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorit',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        itemCount: favoriteProducts.length,
        separatorBuilder: (_, __) => SizedBox(height: 24),
        itemBuilder: (context, index) {
          final product = favoriteProducts[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailProductPage(
                    imageUrl: product['imageUrl'],
                    title: product['title'],
                    price: product['price'],
                    description: product['title'], // Using title as description since it's not available
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 6,
                    color: Colors.grey.shade200,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar produk dengan border radius atas
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      product['imageUrl'],
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(height: 180, color: Colors.grey[200], child: Icon(Icons.broken_image, size: 60, color: Colors.grey)),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(height: 180, child: Center(child: CircularProgressIndicator()));
                      },
                    ),
                  ),

                  // Judul & Harga & Icon Favorite
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Judul dan harga vertical
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['title'],
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                product['price'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: greenColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Icon Favorite (hati)
                        IconButton(
                          icon: Icon(Icons.favorite_border, color: greenColor),
                          onPressed: () {
                            // TODO: Handle unfavorite action
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: greenColor,
        unselectedItemColor: Colors.grey,
        currentIndex: 2, // Set to favorite tab
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), label: 'Cari'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorit'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
        onTap: (index) {
          if (index == 0) { // Beranda
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          } else if (index == 1) { // Cari
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePageWithSearch()),
            );
          } else if (index == 3) { // Profil
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AboutPage()),
            );
          }
        },
      ),
      backgroundColor: Colors.grey.shade100,
    );
  }
}