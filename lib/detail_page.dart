import 'package:flutter/material.dart';

const Color greenColor = Color(0xFF8BC34A);

class DetailProductPage extends StatefulWidget {
  // Anda bisa kirim data produk lewat constructor
  final String imageUrl;
  final String title;
  final String price;
  final String description;
  final String reviews;

  DetailProductPage({
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.description,
    this.reviews = 'Belum ada ulasan untuk produk ini',
  });

  @override
  _DetailProductPageState createState() => _DetailProductPageState();
}

class _DetailProductPageState extends State<DetailProductPage> {
  int quantity = 1;

  void increment() {
    setState(() {
      quantity++;
    });
  }

  void decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Produk', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar produk dengan border ungu dan radius
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple.shade200, width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.network(
                  widget.imageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(height: 200, color: Colors.grey[200], child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
                  },
                ),
              ),
              SizedBox(height: 16),

              // Title
              Text(
                widget.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 8),

              // Price
              Text(
                widget.price,
                style: TextStyle(color: greenColor, fontWeight: FontWeight.w600, fontSize: 18),
              ),
              SizedBox(height: 16),

              // Quantity selector
              Row(
                children: [
                  Text(
                    'Jumlah:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  SizedBox(width: 16),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          icon: Icon(Icons.remove),
                          onPressed: decrement,
                        ),
                        Text(
                          quantity.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          icon: Icon(Icons.add),
                          onPressed: increment,
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 24),

              // Deskripsi Produk
              Text(
                'Deskripsi Produk',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                widget.description,
                style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
              ),
              SizedBox(height: 24),

              // Ulasan Pelanggan
              Text(
                'Ulasan Pelanggan',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                widget.reviews,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              SizedBox(height: 40), // space before button

            ],
          ),
        ),
      ),

      // Tombol tambahkan ke keranjang
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: SizedBox(
          height: 52,
          child: ElevatedButton.icon(
            icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            label: Text(
              'Tambahkan ke Keranjang',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: greenColor,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              // TODO: Implement add to cart functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Berhasil menambahkan $quantity produk ke keranjang')),
              );
            },
          ),
        ),
      ),
    );
  }
}