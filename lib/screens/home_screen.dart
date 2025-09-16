import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {"img": "assets/home/fiqih umrah.png", "label": "Fiqih\nUmrah"},
      {"img": "assets/home/persiapan umrah.png", "label": "Persiapan\nUmrah"},
      {"img": "assets/home/panduan umrah.png", "label": "Panduan\nUmrah"},
      {"img": "assets/home/dzikir dan doa.png", "label": "Dzikir & Doa"},
      {"img": "assets/home/info praktis.png", "label": "Info\nPraktis"},
      {"img": "assets/home/destinasi sejarah.png", "label": "Destinasi\nZiarah"},
      {"img": "assets/home/al quran.png", "label": "Al-Quran"},
      {"img": "assets/home/absensi jamaah.png", "label": "Absensi"},
      {"img": "assets/home/tugas tour leader.png", "label": "Tugas\nTour Leader"},
      {"img": "assets/home/prosedur perjalanan.png", "label": "Prosedur\nPerjalanan"},
      {"img": "assets/home/ceklis tugas.png", "label": "Ceklis\nTugas"},
      {"img": "assets/home/itinerary perjalanan.png", "label": "Itinerary\nPerjalanan"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      // AppBar
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(260),
        child: AppBar(
          backgroundColor: const Color(0xFF842D62),
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          flexibleSpace: Padding(
            padding: const EdgeInsets.fromLTRB(16, 30, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Salam + Notifikasi
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Assalamualaikum, Ghijah!",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Anda masuk sebagai Tour Leader",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications, color: Colors.white),
                    )
                  ],
                ),
                const SizedBox(height: 8),

                // Card jadwal pakai FOTO
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: const DecorationImage(
                      image: AssetImage("assets/home/bagian waktu.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Grid Menu
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.9, // biar kotak seragam
              ),
              itemCount: menus.length,
              itemBuilder: (context, index) {
                final menu = menus[index];
                return MenuItemWidget(
                  imagePath: menu["img"]!,
                  label: menu["label"]!,
                );
              },
            ),
            const SizedBox(height: 20),

            // ==========================
            // Bagian Potensi Masalah
            // ==========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Potensi Masalah",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_forward_ios,
                      size: 14, color: Colors.black),
                  label: const Text(
                    "Lihat Semua",
                    style: TextStyle(color: Colors.black, fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  PotensiCard(
                    imagePath: "assets/home/kesehatan.png",
                  ),
                  SizedBox(width: 12),
                  PotensiCard(
                    imagePath: "assets/home/ibadah.png",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom Nav
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: const Color(0xFF842D62),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(icon: const Icon(Icons.home), color: Colors.white, onPressed: () {}),
            IconButton(icon: const Icon(Icons.assignment), color: Colors.white70, onPressed: () {}),
            const SizedBox(width: 40),
            IconButton(icon: const Icon(Icons.history), color: Colors.white70, onPressed: () {}),
            IconButton(icon: const Icon(Icons.person), color: Colors.white70, onPressed: () {}),
          ],
        ),
      ),

      // Floating Button
      floatingActionButton: SizedBox(
        height: 70,
        width: 70,
        child: FloatingActionButton(
          backgroundColor: Colors.white,
          shape: const CircleBorder(),
          onPressed: () {},
          child: const Icon(
            Icons.qr_code_scanner,
            color: Color(0xFF842D62),
            size: 40,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// ---------------------------
// Menu Item Widget
class MenuItemWidget extends StatelessWidget {
  final String imagePath;
  final String label;

  const MenuItemWidget({super.key, required this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF842D62), // ungu
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            width: 43,
            height: 43,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              color: Colors.white, // teks jadi putih
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------
// Card Item Widget (kalau dipakai lagi nanti)
class CardItem extends StatelessWidget {
  final Color color;
  final String title;
  final IconData icon;

  const CardItem({
    super.key,
    required this.color,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Icon(icon, color: color, size: 28),
        ],
      ),
    );
  }
}

// ---------------------------
// Potensi Card Widget
class PotensiCard extends StatelessWidget {
  final String imagePath;

  const PotensiCard({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 235,
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
