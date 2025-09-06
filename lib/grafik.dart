import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';


class GrafikPage extends StatefulWidget {
  const GrafikPage({super.key});

  @override
  State<GrafikPage> createState() => _GrafikPageState();
}

class _GrafikPageState extends State<GrafikPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  int _selectedIndex = 1; // default ke "Grafik"

  void _onBottomNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Navigasi sesuai index (contoh)
    if (index == 0) {
      Navigator.pop(context); // balik ke home (atau ganti dengan push ke HomePage)
    } else if (index == 2) {
      // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "Grafik Siswa",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "Poppins",
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.blue,
            ),
            indicatorPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: -10),
            labelPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black54,
            labelStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: "Poppins",
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              fontFamily: "Poppins",
            ),
            tabs: const [
              Tab(text: "Presensi Siswa"),
              Tab(text: "Subjects Values"),
              Tab(text: "Daily Activity"),
              Tab(text: "Multiple Intelligences"),
            ],
          ),
        ),

        // 🔹 Konten Tab
        body: TabBarView(
          children: [
            // TAB 1
            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  // Dropdown Bulan & Tahun
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: 50, // 🔹 tinggi box fix
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        children: [
                          // 🔹 Dropdown Bulan
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.blue[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: "Februari",
                                  items: const [
                                    DropdownMenuItem(value: "Januari", child: Text("Januari")),
                                    DropdownMenuItem(value: "Februari", child: Text("Februari")),
                                    DropdownMenuItem(value: "Maret", child: Text("Maret")),
                                  ],
                                  onChanged: (val) {},
                                  icon: const Icon(Icons.arrow_drop_down, color: Colors.black, size: 18),
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  dropdownColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),

                          // 🔹 Dropdown Tahun
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: "2023",
                                  items: const [
                                    DropdownMenuItem(value: "2022", child: Text("2022")),
                                    DropdownMenuItem(value: "2023", child: Text("2023")),
                                    DropdownMenuItem(value: "2024", child: Text("2024")),
                                  ],
                                  onChanged: (val) {},
                                  icon: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 18),
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  dropdownColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                  const SizedBox(height: 20),

                  // Kalender
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: TableCalendar(
                        firstDay: DateTime.utc(2020, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        focusedDay: _focusedDay,
                        selectedDayPredicate: (day) {
                          return isSameDay(_selectedDay, day);
                        },
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        },
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                        ),
                        daysOfWeekStyle: const DaysOfWeekStyle(
                          weekdayStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                          weekendStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                          ),
                        ),
                        calendarBuilders: CalendarBuilders(
                          dowBuilder: (context, day) {
                            final text = ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"][day.weekday % 7];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 0), // padding atas bawah
                              child: Center(
                                child: Text(
                                  text,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: day.weekday == DateTime.sunday ? Colors.black : Colors.black,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        calendarStyle: const CalendarStyle(
                          todayDecoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          selectedDecoration: BoxDecoration(
                            color: Colors.deepPurple,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Statistik Kehadiran
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: const [
                        _StatCard("Jumlah Kehadiran", "22", Colors.blue, Icons.check_circle),
                        _StatCard("Jumlah Telat", "10", Colors.amber, Icons.access_time),
                        _StatCard("Jumlah Ijin", "08", Colors.green, Icons.event_busy),
                        _StatCard("Jumlah Alpha", "15", Colors.red, Icons.cancel),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),

            // TAB 2
            const Center(child: Text("📊 Subjects Values")),
            // TAB 3
            const Center(child: Text("📈 Daily Activity")),
            // TAB 4
            const Center(child: Text("🧠 Multiple Intelligences")),
          ],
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
      ),
    );
  }
}

// 🔹 Statistik Card
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard(this.title, this.value, this.color, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minWidth: 150, // biar nggak terlalu kecil
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // ✅ box mengikuti isi
        children: [
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            value,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

