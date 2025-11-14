import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'product.dart';
import 'home_page.dart';
import 'favorite_page.dart';
import 'about_page.dart';

const Color greenColor = Color(0xFF8BC34A);

class HomePageWithSearch extends StatelessWidget {
  final List<Product> products = [
    Product(
      imageUrl: 'https://cf.shopee.co.id/file/38fd479cbc9b64bb227fbe42d60e7f80',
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(Icons.eco, color: greenColor, size: 32),
        ),
        title: Text('EcoCart', style: TextStyle(color: greenColor, fontWeight: FontWeight.bold)),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(products),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Image.network(
                product.imageUrl,
                width: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image, size: 40),
              ),
              title: Text(product.title),
              subtitle: Text(product.price, style: TextStyle(color: greenColor, fontWeight: FontWeight.w600)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => DetailProductPage(
                    imageUrl: product.imageUrl,
                    title: product.title,
                    price: product.price,
                    description: product.description,
                  ),
                ));
              },
            ),
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: greenColor,
        unselectedItemColor: Colors.grey,
        currentIndex: 1, // Set to search tab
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
        },
      ),
    );
  }
}

// SearchDelegate untuk produk
class ProductSearchDelegate extends SearchDelegate<Product?> {
  final List<Product> products;

  ProductSearchDelegate(this.products);

  @override
  String get searchFieldLabel => 'Cari produk...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if(query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return BackButton();
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = products.where((p) =>
      p.title.toLowerCase().contains(query.toLowerCase())
    ).toList();

    if (results.isEmpty) {
      return Center(
        child: Text('Tidak ditemukan produk dengan kata kunci "$query"'),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (_, index) {
        final product = results[index];
        return ListTile(
          leading: Image.network(
            product.imageUrl,
            width: 56,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image, size: 40),
          ),
          title: Text(product.title),
          subtitle: Text(product.price, style: TextStyle(color: greenColor)),
          onTap: () {
            close(context, product);
            Navigator.push(context, MaterialPageRoute(
              builder: (_) => DetailProductPage(
                imageUrl: product.imageUrl,
                title: product.title,
                price: product.price,
                description: product.description,
              ),
            ));
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty ? [] : products.where((p) =>
      p.title.toLowerCase().contains(query.toLowerCase())
    ).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (_, index) {
        final product = suggestions[index];
        return ListTile(
          title: Text(product.title),
          onTap: () {
            query = product.title;
            showResults(context);
          },
        );
      },
    );
  }
}