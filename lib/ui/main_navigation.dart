import 'package:flutter/material.dart';
import 'beranda.dart';
import 'career_page.dart';
import 'lamaran_page.dart';
import 'profil_page.dart';

class MainNavigation extends StatefulWidget {
  final int selectedIndex; // <-- Tambahkan parameter

  const MainNavigation({
    super.key,
    this.selectedIndex = 0, // <-- Default ke Beranda
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int pageIndex;

  final List<Widget> pages = [
    Beranda(),
    CareerPage(),
    LamaranPage(selectedTab: "applied"),
    ProfilPage(),
  ];

  @override
  void initState() {
    super.initState();

    // Gunakan index yang diterima dari halaman lain
    pageIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            pageIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Career"),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: "Activity",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
