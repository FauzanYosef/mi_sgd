import 'package:flutter/material.dart';
import 'cctv.dart';
import 'grafik.dart';
import 'rapor.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Header
              Container(
                height: 500,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // 🔹 Logo + Text
                        Row(
                          children: [
                            Image.asset(
                              "assets/img/logo.png",
                              height: 48,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "Madrasah\nIbtidaiyah Unggulan \nSunan Gunung Djati Bandung",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: "Poppins",
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                        const CircleAvatar(
                          backgroundImage: AssetImage("assets/img/user.png"),
                          radius: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Transform.translate(
                      offset: const Offset(0, -35), // geser ke atas 40px
                      child: Row(
                        children: [
                          Expanded(
                            child: Image.asset(
                              "assets/img/img1.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Grid Menu
              Transform.translate(
                offset: const Offset(0, -60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 25,
                    mainAxisSpacing: 12,
                    children: [
                      _buildMenu("Cctv", "assets/img/cctv.png"),
                      _buildMenu("Grafik Siswa", "assets/img/chart.png"),
                      _buildMenu("Rapor", "assets/img/konsultasi.png"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 0),

              // 🔹 Informasi Terbaru
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Informasi Terbaru",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Poppins",
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildNewsCard(
                      "assets/img/berita.png",
                      "Telah Dibuka Pendaftaran Siswa Baru Tahun 2023-2024",
                      "12 Januari 2023",
                    ),
                    _buildNewsCard(
                      "assets/img/berita.png",
                      "Pengumuman Libur Sekolah Semester Genap",
                      "10 Januari 2023",
                    ),
                    _buildNewsCard(
                      "assets/img/berita.png",
                      "Pengumuman Libur Sekolah Semester Genap",
                      "10 Januari 2023",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      // 🔹 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: const Color(0xFF1976D2),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: "Notifikasi"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // 🔹 Widget Grid Menu Item
  Widget _buildMenu(String title, String iconPath) {
    return InkWell(
      onTap: () {
        if (title == "Cctv") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CctvPage()),
          );
        }
        else if (title == "Grafik Siswa") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GrafikPage()),
          );
        }
          else if (title == "Rapor") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RaporPage()),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, height: 48),
            const SizedBox(height: 15),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontFamily: "Poppins",
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget Card Informasi
  Widget _buildNewsCard(String image, String title, String date) {
    return Container(
      width: 240,
      margin: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(image,
                height: 100, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins",
                    )),
                const SizedBox(height: 4),
                Text(date, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
