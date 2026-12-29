import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arif Profile App',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String nama = 'Muhammad Arif Fauzi Maulana';
  final String kampus = 'Politeknik Elektronika Negeri Surabaya';
  final String prodi = 'Sains Data';
  final String semester = 'Semester 1 (satu)';

  static const List<String> minat = [
    'Programming',
    'Mobile Development',
    'Technology',
    'Music',
    'Soccer',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F8),
      appBar: AppBar(
        title: const Text(
          'My Student Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 41, 190, 240),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                // Kartu Profil
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3949AB), Color(0xFF7986CB)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 48,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.indigo,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        nama,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Mahasiswa',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      const SizedBox(height: 15),
                      const Chip(
                        label: Text('Mobile Development'),
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(color: Colors.indigo),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Tentang Saya
                buildCard(
                  title: 'Tentang Saya',
                  icon: Icons.person_outline,
                  child: const Text(
                    'Halo! Saya adalah mahasiswa yang tertarik '
                    'dengan dunia teknologi, pemrograman, dan '
                    'pengembangan aplikasi mobile.',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                ),

                const SizedBox(height: 15),

                // Informasi Akademik
                buildCard(
                  title: 'Informasi Akademik',
                  icon: Icons.school_outlined,
                  child: Column(
                    children: [
                      buildInfo('Perguruan Tinggi', 'PENS'),
                      buildInfo('Program Studi', 'SAINS DATA'),
                      buildInfo('Semester', '1 (satu)'),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // Minat dan Hobi
                buildCard(
                  title: 'Minat dan Hobi',
                  icon: Icons.favorite_outline,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: minat.map((item) {
                      return Chip(
                        label: Text(item),
                        backgroundColor: const Color(0xFFE8EAF6),
                        labelStyle: const TextStyle(color: Colors.indigo),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  '© 2026 My Student Profile',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.indigo),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget buildInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
