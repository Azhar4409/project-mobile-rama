import 'package:flutter/material.dart';
import 'home_page.dart';
import 'search_page.dart';
import 'favorite_page.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const Color textColor = Colors.black87;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(color: Colors.black),
        title: Text(
          'Tentang Kami',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green.shade100,
              child: Icon(
                Icons.eco,
                color: Colors.green.shade700,
                size: 48,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Tentang Kami',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: textColor,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'EcoCart didirikan dengan satu misi: untuk membuat belanja berkelanjutan dapat diakses oleh semua orang. Kami percaya bahwa setiap pilihan kecil dapat membuat perbedaan besar bagi planet kita. Dari produk rumah tangga hingga kebutuhan pribadi, kami mengkurasi berbagai item yang ramah lingkungan dan etis.',
              style: TextStyle(fontSize: 14, color: textColor, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 16),
            Text(
              'Visi kami adalah menciptakan komunitas di mana konsumsi yang bertanggung jawab adalah norma. Kami bekerja sama dengan pemasok yang berbagi nilai-nilai kami, memastikan bahwa setiap produk di platform kami memenuhi standar berkelanjutan dan kualitas tertinggi.',
              style: TextStyle(fontSize: 14, color: textColor, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 16),
            Text(
              'Bergabunglah dengan EcoCart dan jadilah bagian dari gerakan menuju masa depan yang lebih hijau. Bersama, kita bisa membangun dunia yang lebih baik untuk generasi mendatang.',
              style: TextStyle(fontSize: 14, color: textColor, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 32),

            // Media Sosial Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.camera_alt_outlined),
                  iconSize: 28,
                  color: Colors.grey.shade800,
                  onPressed: () {
                    // TODO: Open Instagram link
                  },
                ),
                SizedBox(width: 24),
                IconButton(
                  icon: Icon(Icons.facebook_outlined),
                  iconSize: 28,
                  color: Colors.grey.shade800,
                  onPressed: () {
                    // TODO: Open Facebook link
                  },
                ),
                SizedBox(width: 24),
                IconButton(
                  icon: Icon(Icons.alternate_email_outlined),
                  iconSize: 28,
                  color: Colors.grey.shade800,
                  onPressed: () {
                    // TODO: Open Twitter link
                  },
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF8BC34A),
        unselectedItemColor: Colors.grey,
        currentIndex: 3, // Set to profile tab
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
          } else if (index == 2) { // Favorit
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FavoritePage()),
            );
          }
        },
      ),
    );
  }
}