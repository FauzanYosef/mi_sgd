import 'package:flutter/material.dart';

class RaporPage extends StatefulWidget {
  const RaporPage({super.key});

  @override
  State<RaporPage> createState() => _RaporPageState();
}

class _RaporPageState extends State<RaporPage> {
  int _selectedIndex = 1; // default ke "Rapor"

  // 🔹 Data contoh list rapor
  final List<Map<String, String>> raporList = const [
    {
      "kelas": "Kelas 1",
      "semester": "Semester 1",
      "tahun": "2022/2023",
    },
    {
      "kelas": "Kelas 1",
      "semester": "Semester 2",
      "tahun": "2022/2023",
    },
    {
      "kelas": "Kelas 2",
      "semester": "Semester 1",
      "tahun": "2023/2024",
    },
    {
      "kelas": "Kelas 2",
      "semester": "Semester 2",
      "tahun": "2023/2024",
    },
    {
      "kelas": "Kelas 3",
      "semester": "Semester 1",
      "tahun": "2024/2025",
    },
  ];

  void _onBottomNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pop(context); // 🔹 contoh balik ke home
    } else if (index == 1) {
      // sudah di Rapor
    } else if (index == 2) {
      // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Rapor",
          style: TextStyle(fontFamily: "Poppins"),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: raporList.length,
        itemBuilder: (context, index) {
          final rapor = raporList[index];
          return Card(
            color: Colors.white,
            elevation: 0, // flat style
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: Colors.blue.shade100,
                width: 1,
              ),
            ),
            margin: const EdgeInsets.only(bottom: 20),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12, // 🔹 size box atas bawah
              ),
              leading: CircleAvatar(
                backgroundColor: Colors.blue[100],
                child: const Icon(Icons.book, color: Colors.blue),
              ),
              title: Text(
                "${rapor["kelas"]} - ${rapor["semester"]}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Poppins",
                ),
              ),
              subtitle: Text(
                "Tahun Ajaran: ${rapor["tahun"]}",
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: "Poppins",
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Buka Rapor ${rapor["kelas"]} - ${rapor["semester"]}",
                    ),
                  ),
                );
              },
            ),
          );
        },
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
}
