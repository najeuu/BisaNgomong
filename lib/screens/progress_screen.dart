import 'package:flutter/material.dart';

// Import halaman Analisis (sesuaikan path jika berbeda)
import 'analisis_screen.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _hoveredIndex = -1;
  Offset _hoverPosition = Offset.zero;

  final List<double> _scores = [65, 70, 68, 75, 78, 85, 82];
  final List<String> _days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xffF8FAFC),
        body: Column(
          children: [
            // HEADER GRADASI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xff1E4D70), Color(0xff096E61)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Progress & Riwayat',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTopStatCard('24', 'Total\nLatihan'),
                      _buildTopStatCard('78', 'Rata-rata\nSkor'),
                      _buildTopStatCard('7', 'Streak\nHari'),
                    ],
                  ),
                ],
              ),
            ),

            // TAB BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xffE2E8F0)),
                ),
                child: const TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    color: Color(0xffE2E8F0),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  labelColor: Color(0xff1E293B),
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  tabs: [
                    Tab(text: 'Statistik'),
                    Tab(text: 'Pencapaian'),
                    Tab(text: 'Riwayat'),
                  ],
                ),
              ),
            ),

            // TAB CONTENT
            Expanded(
              child: TabBarView(
                children: [
                  _buildTabStatistik(),
                  _buildTabPencapaian(),
                  _buildTabRiwayat(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopStatCard(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAB 1: STATISTIK
  Widget _buildTabStatistik() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Perkembangan Minggu Ini',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xff1E293B)),
              ),
              Icon(Icons.trending_up, color: Colors.green, size: 20),
            ],
          ),
          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xffE2E8F0)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('100', style: TextStyle(fontSize: 10, color: Colors.grey)),
                        SizedBox(height: 14),
                        Text('75', style: TextStyle(fontSize: 10, color: Colors.grey)),
                        SizedBox(height: 14),
                        Text('50', style: TextStyle(fontSize: 10, color: Colors.grey)),
                        SizedBox(height: 14),
                        Text('25', style: TextStyle(fontSize: 10, color: Colors.grey)),
                        SizedBox(height: 14),
                        Text('0', style: TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          SizedBox(
                            height: 160,
                            child: MouseRegion(
                              onHover: (event) {
                                final RenderBox box = context.findRenderObject() as RenderBox;
                                final Offset local = event.localPosition;

                                double dx = (box.size.width - 50) / (_scores.length - 1);
                                int closest = -1;
                                double minDist = 35;

                                for (int i = 0; i < _scores.length; i++) {
                                  double px = i * dx;
                                  double py = 130 * (1 - (_scores[i] / 100));
                                  double dist = (local - Offset(px, py)).distance;

                                  if (dist < minDist) {
                                    minDist = dist;
                                    closest = i;
                                  }
                                }

                                setState(() {
                                  _hoveredIndex = closest;
                                  if (closest != -1) {
                                    _hoverPosition = Offset(
                                      closest * dx,
                                      130 * (1 - (_scores[closest] / 100)),
                                    );
                                  }
                                });
                              },
                              onExit: (_) => setState(() => _hoveredIndex = -1),
                              child: CustomPaint(
                                painter: LineChartPainter(hoveredIndex: _hoveredIndex),
                                size: const Size(double.infinity, 130),
                              ),
                            ),
                          ),

                          if (_hoveredIndex != -1)
                            Positioned(
                              left: _hoverPosition.dx - 50,
                              top: _hoverPosition.dy - 75,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                  border: Border.all(color: const Color(0xffE2E8F0)),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _days[_hoveredIndex],
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                    Text(
                                      'score : ${_scores[_hoveredIndex].round()}',
                                      style: const TextStyle(
                                        color: Color(0xff2E549A),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.only(left: 32, right: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Sen', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Sel', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Rab', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Kam', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Jum', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Sab', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      Text('Min', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Breakdown per Kategori',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xff1E293B)),
          ),
          const SizedBox(height: 12),

          _buildCategoryProgressRow('Kejelasan', 85, const Color(0xff096E61)),
          _buildCategoryProgressRow('Kecepatan', 78, const Color(0xffE2A45C)),
          _buildCategoryProgressRow('Intonasi', 92, const Color(0xff2E549A)),
          _buildCategoryProgressRow('Durasi', 88, const Color(0xff916BF2)),
        ],
      ),
    );
  }

  Widget _buildCategoryProgressRow(String title, int score, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xff475569),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$score',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: score / 100,
            backgroundColor: const Color(0xffF1F5F9),
            color: color,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildTabPencapaian() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        _buildAchievementCard('Pemula Berbakat', 'Selesaikan 5 latihan pertama', Icons.workspace_premium, true),
        _buildAchievementCard('Konsisten 7 Hari', 'Latihan setiap hari selama seminggu', Icons.stars_outlined, true),
        _buildAchievementCard('Skor Sempurna', 'Dapatkan skor 90+ dalam satu latihan', Icons.lock_outline, false),
        _buildAchievementCard('Master Speaker', 'Selesaikan 50 latihan', Icons.lock_outline, false),
      ],
    );
  }

  Widget _buildAchievementCard(String title, String desc, IconData icon, bool isUnlocked) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnlocked ? const Color(0xffFEF9C3) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUnlocked ? const Color(0xffFEF08A) : const Color(0xffE2E8F0),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isUnlocked ? Colors.orange.shade100 : Colors.grey.shade100,
            child: Icon(icon, color: isUnlocked ? Colors.orange : Colors.grey),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isUnlocked ? const Color(0xff854D0E) : const Color(0xff1E293B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 12,
                    color: isUnlocked ? const Color(0xffA16207) : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.emoji_events_outlined,
            color: isUnlocked ? Colors.orange : Colors.grey.shade300,
            size: 20,
          ),
        ],
      ),
    );
  }

  // TAB 3: RIWAYAT (BISA DIKLIK)
  Widget _buildTabRiwayat() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        _buildHistoryTile(context, 'Presentasi Produk', 'Formal • 3:24', '85', '19 Mei 2026', Colors.green),
        _buildHistoryTile(context, 'Diskusi Kelompok', 'Kasual • 4:15', '72', '18 Mei 2026', Colors.orange),
        _buildHistoryTile(context, 'Pidato Singkat', 'Improvisasi • 2:45', '90', '16 Mei 2026', Colors.blue),
        _buildHistoryTile(context, 'Cerita Pengalaman', 'Storytelling • 5:10', '78', '15 Mei 2026', Colors.purple),
      ],
    );
  }

  // History Tile dengan navigasi ke AnalisisScreen
  Widget _buildHistoryTile(
    BuildContext context,
    String title,
    String detail,
    String score,
    String date,
    Color scoreColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffE2E8F0)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AnalisisScreen(modeTitle: title),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(date, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xff1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(detail, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    score,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: scoreColor,
                    ),
                  ),
                  const Text('Skor', style: TextStyle(color: Colors.grey, fontSize: 10)),
                ],
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// CUSTOM PAINTER
// ==========================================
class LineChartPainter extends CustomPainter {
  final int hoveredIndex;

  LineChartPainter({required this.hoveredIndex});

  @override
  void paint(Canvas canvas, Size size) {
    final List<double> scores = [65, 70, 68, 75, 78, 85, 82];

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xffE2E8F0)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= 4; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 4),
        Offset(size.width, size.height * i / 4),
        gridPaint,
      );
    }

    // Points
    List<Offset> points = [];
    double dx = size.width / (scores.length - 1);

    for (int i = 0; i < scores.length; i++) {
      points.add(Offset(i * dx, size.height * (1 - scores[i] / 100)));
    }

    // Line
    final linePaint = Paint()
      ..color = const Color(0xff1E4D70)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], linePaint);
    }

    // Nodes
    for (int i = 0; i < points.length; i++) {
      bool isHovered = i == hoveredIndex;
      double radius = isHovered ? 7.0 : 4.5;

      canvas.drawCircle(points[i], radius, Paint()..color = const Color(0xff1E4D70));
      canvas.drawCircle(
        points[i],
        radius,
        Paint()
          ..color = isHovered ? const Color(0xff096E61) : Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = isHovered ? 2.5 : 1.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) {
    return oldDelegate.hoveredIndex != hoveredIndex;
  }
}