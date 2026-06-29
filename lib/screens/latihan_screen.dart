import 'package:flutter/material.dart';
import 'perekaman_screen.dart'; // Jalur import yang benar jika satu folder

class LatihanScreen extends StatelessWidget {
  const LatihanScreen({super.key});

  // Data Konten Kartu Mode Latihan sesuai Gambar Figma Anda
  final List<Map<String, dynamic>> modes = const [
    {
      'title': 'Presentasi Formal',
      'desc': 'Latihan untuk presentasi bisnis dan akademis',
      'icon': Icons.business_center_outlined,
      'color': Color(0xff2E549A),
    },
    {
      'title': 'Diskusi Kasual',
      'desc': 'Melatih percakapan sehari-hari dengan natural',
      'icon': Icons.groups_outlined,
      'color': Color(0xff2A8778),
    },
    {
      'title': 'Improvisasi',
      'desc': 'Berpidato spontan dengan topik acak',
      'icon': Icons.electric_bolt_outlined,
      'color': Color(0xffF28A35),
    },
    {
      'title': 'Storytelling',
      'desc': 'Berlatih menceritakan cerita dengan menarik',
      'icon': Icons.menu_book_outlined,
      'color': Color(0xff916BF2),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tombol Back dan Judul Atas
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Color(0xff1A4B6E)),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pilih Mode Latihan',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff1A4B6E)),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Pilih mode yang sesuai dengan kebutuhanmu',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // Daftar Kartu Mode Latihan (Sudah Ditambahkan Fitur Klik)
                Column(
                  children: modes.map((item) {
                    return InkWell(
                      onTap: () {
                        // AKSI KLIK: Pindah ke halaman perekaman dengan membawa judul mode-nya
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PerekamanScreen(modeTitle: item['title']),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: item['color'],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            // Efek lingkaran abstrak tipis di background kartu seperti di Figma
                            Positioned(
                              right: -20,
                              bottom: -20,
                              child: CircleAvatar(
                                radius: 70,
                                backgroundColor: Colors.white.withOpacity(0.08),
                              ),
                            ),
                            Positioned(
                              right: 20,
                              bottom: 40,
                              child: CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.white.withOpacity(0.05),
                              ),
                            ),
                            
                            // Konten di dalam Kartu
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Baris Atas: Ikon dan Label Popular
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.white.withOpacity(0.2),
                                        foregroundColor: Colors.white,
                                        child: Icon(item['icon']),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Text('Popular', style: TextStyle(color: Colors.white, fontSize: 11)),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  
                                  // Judul & Deskripsi Mode
                                  Text(
                                    item['title'],
                                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['desc'],
                                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                                  ),
                                  const SizedBox(height: 16),
                                  
                                  // Baris Tag Bawah (Durasi & AI Feedback)
                                  Row(
                                    children: [
                                      _buildTag(Icons.schedule, '2-5 menit'),
                                      const SizedBox(width: 10),
                                      _buildTag(Icons.psychology, 'AI Feedback'),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

                // Kotak Tips Kuning Paling Bawah
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xffFEF9C3),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xffFEF08A)),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.lightbulb, color: Color(0xffEAB308), size: 24),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tips',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xff854D0E)),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Cari tempat yang tenang dan pastikan microphone berfungsi dengan baik untuk hasil terbaik!',
                              style: TextStyle(fontSize: 12, color: Color(0xff854D0E), height: 1.4),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Komponen pembantu untuk membuat tag kecil di dalam kartu
  Widget _buildTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
