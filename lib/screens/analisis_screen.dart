import 'package:flutter/material.dart';

class AnalisisScreen extends StatelessWidget {
  final String modeTitle;

  const AnalisisScreen({
    super.key,
    required this.modeTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ==========================================
            // 1. HEADER GRADASI & KARTU SKOR
            // ==========================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 50,
                left: 24,
                right: 24,
                bottom: 24,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xff1E4D70), Color(0xff096E61)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.share_outlined, color: Colors.white),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.file_download_outlined, color: Colors.white),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Hasil Analisis',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$modeTitle • 3 menit 24 detik',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Kartu Skor Utama
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Skor Keseluruhan',
                          style: TextStyle(
                            color: Color(0xff64748B),
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 20),

                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 140,
                              height: 140,
                              child: CircularProgressIndicator(
                                value: 0.85,
                                strokeWidth: 14,
                                backgroundColor: const Color(0xffF1F5F9),
                                color: const Color(0xff096E61),
                              ),
                            ),
                            const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '85',
                                  style: TextStyle(
                                    fontSize: 44,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff1E293B),
                                  ),
                                ),
                                Text(
                                  'Bagus!',
                                  style: TextStyle(
                                    color: Color(0xff096E61),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        Container(
                          width: 160,
                          height: 6,
                          decoration: BoxDecoration(
                            color: const Color(0xff096E61),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ==========================================
            // 2. DETAIL ANALISIS
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detail Analisis',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),

                  _buildFigmaDetailRow(Icons.volume_up_outlined, 'Kejelasan', 85, const Color(0xff096E61)),
                  _buildFigmaDetailRow(Icons.speed_outlined, 'Kecepatan', 78, const Color(0xffE2A45C)),
                  _buildFigmaDetailRow(Icons.mic_none_outlined, 'Intonasi', 92, const Color(0xff2E549A)),
                  _buildFigmaDetailRow(Icons.access_time, 'Durasi', 88, const Color(0xff916BF2)), // ← Dipindah ke bawah Intonasi

                  const SizedBox(height: 24),

                  // Transkrip
                  const Text(
                    'Transkrip',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xffE2E8F0)),
                    ),
                    child: const Text(
                      '“Selamat pagi semuanya. Hari ini saya akan mempresentasikan produk baru kami yang inovatif. Produk ini dirancang khusus untuk memenuhi kebutuhan modern dengan teknologi terkini. Dengan fitur-fitur unggulan yang kami tawarkan, kami yakin produk ini akan memberikan solusi terbaik untuk pelanggan kami.”',
                      style: TextStyle(
                        color: Color(0xff475569),
                        height: 1.6,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Saran AI
                  const Text(
                    'Saran dari AI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xffDBEAFE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.smart_toy_outlined, color: Color(0xff1E3A8A)),
                            SizedBox(width: 10),
                            Text(
                              'Tips Peningkatan',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xff1E3A8A),
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        _FigmaBulletTips(text: 'Coba variasikan intonasi lebih banyak untuk membuat presentasi lebih menarik.'),
                        _FigmaBulletTips(text: 'Kecepatan bicara sudah bagus, pertahankan tempo yang konsisten.'),
                        _FigmaBulletTips(text: 'Tambahkan jeda singkat setelah poin penting untuk penekanan.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Tombol Aksi
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff22427C),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Latihan Lagi',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xff22427C), width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text(
                        'Kembali ke Beranda',
                        style: TextStyle(
                          color: Color(0xff22427C),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk Detail Row
  Widget _buildFigmaDetailRow(IconData icon, String kriteria, int skor, Color warnaUtama) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xff475569)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      kriteria,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xff1E293B),
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '$skor',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: warnaUtama,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: skor / 100,
                  backgroundColor: const Color(0xffF1F5F9),
                  color: warnaUtama,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Komponen Bullet Tips
class _FigmaBulletTips extends StatelessWidget {
  final String text;

  const _FigmaBulletTips({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '•  ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xff1E3A8A),
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xff1E3A8A),
                fontSize: 13,
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}