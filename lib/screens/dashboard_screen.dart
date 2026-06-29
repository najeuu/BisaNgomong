import 'package:flutter/material.dart';
import '../widgets/stat_item.dart';
import '../widgets/activity_tile.dart';
import '../widgets/quick_action_card.dart';
import 'latihan_screen.dart'; 
import 'progress_screen.dart';
import 'analisis_screen.dart'; 

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER UTAMA
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1B5177), Color(0xFF0A665D)],
                ),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Selamat Datang,', style: TextStyle(color: Colors.white70, fontSize: 14)),
                          SizedBox(height: 4),
                          Text('Nazwa Putri 👋', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: const Icon(Icons.person_outline, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Tombol "Mulai Latihan"
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const LatihanScreen()));
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      height: 54,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.volume_up, color: Color(0xff1A4B6E)), 
                          SizedBox(width: 8),
                          Text('Mulai Latihan', style: TextStyle(color: Color(0xff1A4B6E), fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // KONTEN BAWAH
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // STATISTIK MINGGU INI
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Statistik Minggu Ini', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff1E293B))),
                      TextButton(
                        onPressed: () {
                          // KLIK LIHAT SEMUA: Pindah ke ProgressScreen
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressScreen()));
                        }, 
                        child: const Text('Lihat Semua', style: TextStyle(color: Color(0xff096B60))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xffE2E8F0))),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        StatItem(value: '24', label: 'Total Latihan', icon: Icons.access_time, iconColor: Colors.orange),
                        StatItem(value: '78', label: 'Rata-rata Skor', icon: Icons.adjust, iconColor: Colors.teal),
                        StatItem(value: '+12%', label: 'Peningkatan', icon: Icons.trending_up, iconColor: Colors.blue),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // AKTIVITAS TERAKHIR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Aktivitas Terakhir', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff1E293B))),
                      TextButton(
                        onPressed: () {
                          // KLIK TULISAN RIWAYAT: Langsung lompat ke ProgressScreen (bisa lihat riwayat lengkap)
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressScreen()));
                        }, 
                        child: const Text('Riwayat', style: TextStyle(color: Colors.grey)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // LIST KARTU AKTIVITAS (Bisa diklik menuju AnalisisScreen)
                  _buildDashboardActivityClick(context, 'Presentasi Produk', '2 jam lalu', '85', 'Formal'),
                  _buildDashboardActivityClick(context, 'Diskusi Kelompok', '1 hari lalu', '72', 'Kasual'),
                  _buildDashboardActivityClick(context, 'Pidato Singkat', '3 hari lalu', '90', 'Improvisasi'),
                  
                  const SizedBox(height: 24),

                  // AKSI CEPAT
                  const Text('Aksi Cepat', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff1E293B))),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // 1. LIHAT PROGRESS -> Pindah ke ProgressScreen
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressScreen()));
                          },
                          child: QuickActionCard(title: 'Lihat Progress', icon: Icons.bar_chart, color: const Color(0xff096B60).withOpacity(0.8)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // 2. MODE BARU -> Pindah ke LatihanScreen
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const LatihanScreen()));
                          },
                          child: QuickActionCard(title: 'Mode Baru', icon: Icons.track_changes, color: Colors.orange.shade800),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembantu pembungkus klik kartu aktivitas terakhir dashboard
  Widget _buildDashboardActivityClick(BuildContext context, String title, String time, String score, String type) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => AnalisisScreen(modeTitle: title)));
      },
      child: ActivityTile(title: title, time: time, score: score, type: type),
    );
  }
}
