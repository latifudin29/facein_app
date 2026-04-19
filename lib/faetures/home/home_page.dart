import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:facein_app/core/theme/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final headerHeight = size.height * 0.26;
    final dynamicSpace = headerHeight * 0.12;
    final safeTop = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: CustomColors.primaryBackground,

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: headerHeight,
            stretch: true,
            pinned: true,
            floating: true,
            snap: true,
            backgroundColor: CustomColors.primaryBackground,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: EdgeInsets.fromLTRB(24, safeTop + 40, 24, 24),
                child: _header(),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: EdgeInsets.only(top: dynamicSpace),
                  padding: EdgeInsets.fromLTRB(24, safeTop + 40, 24, 24),
                  decoration: const BoxDecoration(
                    color: CustomColors.secondaryBackground,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _absenMasuk(),
                      const SizedBox(height: 15),
                      _riwayat(),
                    ],
                  ),
                ),

                Positioned(top: 0, left: 24, right: 24, child: _summaryCard()),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: CustomColors.content,
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: CustomColors.primaryBackground,
        unselectedItemColor: CustomColors.grayText,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset('assets/icon-beranda.PNG', width: 40),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/icon-riwayat.PNG', width: 35),
            label: "Riwayat",
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/icon-laporan.PNG', width: 35),
            label: "Laporan",
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/icon-profil.PNG', width: 35),
            label: "Profil",
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Selamat datang,",
                    style: TextStyle(
                      color: CustomColors.whiteText,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Latifudin Ma'arif",
                    style: TextStyle(
                      color: CustomColors.whiteText,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(child: Icon(Icons.person)),
          ],
        ),

        const SizedBox(height: 18),

        // GLASS CARD
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white24),
              ),
              child: Row(
                children: [
                  Image.asset('assets/icon-calendar.PNG', width: 40),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hari Ini",
                          style: TextStyle(
                            color: CustomColors.whiteText,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "Kamis, 30 April 2026",
                          style: TextStyle(
                            color: CustomColors.whiteText,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "08:00",
                      style: TextStyle(color: CustomColors.whiteText),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: CustomColors.content,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _summaryItem("18", "Hadir", CustomColors.greenText),
          _verticalDivider(),
          _summaryItem("2", "Terlambat", CustomColors.orangeText),
          _verticalDivider(),
          _summaryItem("1", "Absen", CustomColors.redText),
          _verticalDivider(),
          _summaryItem("86%", "Kehadiran", CustomColors.blackText),
        ],
      ),
    );
  }

  Widget _summaryItem(String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: CustomColors.grayText),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 40,
      width: 1,
      color: CustomColors.grayText.withOpacity(0.5),
    );
  }

  Widget _absenMasuk() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "ABSENSI HARI INI",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: CustomColors.dark,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: CustomColors.blackText.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Image.asset(
                'assets/icon-faceRecognation.PNG',
                width: 40,
                height: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Absen Masuk",
                      style: TextStyle(
                        color: CustomColors.whiteText,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "Tap untuk scan wajah",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: CustomColors.whiteText,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _riwayat() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "RIWAYAT TERKINI",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CustomColors.content,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: CustomColors.grayText),
            boxShadow: [
              BoxShadow(
                color: CustomColors.blackText.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              _history(
                "07:55",
                "Rabu, 29 April 2026",
                "Hadir",
                CustomColors.greenText,
              ),
              _horizontalDivider(),
              _history(
                "08:40",
                "Selasa, 28 April 2026",
                "Terlambat",
                CustomColors.orangeText,
              ),
              _horizontalDivider(),
              _history(
                "07:30",
                "Senin, 27 April 2026",
                "Hadir",
                CustomColors.greenText,
              ),
              _horizontalDivider(),
              _history(
                "07:43",
                "Jumat, 24 April 2026",
                "Hadir",
                CustomColors.greenText,
              ),
              _horizontalDivider(),
              _history(
                "07:52",
                "Kamis, 23 April 2026",
                "Hadir",
                CustomColors.greenText,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _horizontalDivider() {
    return Container(height: 1, color: CustomColors.grayText.withOpacity(0.5));
  }

  Widget _history(String t, String d, String s, Color c) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: CustomColors.greenText,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: CustomColors.blackText,
                  ),
                ),
                Text(
                  d,
                  style: const TextStyle(
                    fontSize: 13,
                    color: CustomColors.grayText,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: c.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              s,
              style: TextStyle(
                color: c,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
