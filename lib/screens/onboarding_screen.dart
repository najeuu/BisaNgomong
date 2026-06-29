import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      'title': 'Latih\nKemampuan\nBerbicara',
      'desc': 'Praktikkan public speaking dengan feedback real-time dari AI',
      'icon': Icons.mic_none_outlined,
      'iconColor': Colors.orangeAccent,
    },
    {
      'title': 'Analisis\nMendalam',
      'desc': 'Dapatkan analisis lengkap tentang intonasi, kecepatan, dan kejelasan',
      'icon': Icons.trending_up,
      'iconColor': Colors.teal,
    },
    {
      'title': 'Pantau\nPerkembangan',
      'desc': 'Lihat progres dan raih pencapaian dalam perjalanan belajarmu',
      'icon': Icons.emoji_events_outlined,
      'iconColor': Colors.blueAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (_currentPage < 2)
            TextButton(
              onPressed: () => _pageController.jumpToPage(2),
              child: const Text('Lewati', style: TextStyle(color: Colors.grey)),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _onboardingData.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final item = _onboardingData[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: item['iconColor'].withOpacity(0.1),
                          child: Icon(item['icon'], size: 45, color: item['iconColor']),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          item['title'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xff1E293B), height: 1.3),
                        ),
                        const SizedBox(height: 16),
                        Text(item['desc'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.5)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 6,
                        width: _currentPage == index ? 24 : 6,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? const Color(0xff1E40AF) : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < 2) {
                          _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const DashboardScreen()),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1E40AF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_currentPage == 2 ? 'Mulai Sekarang' : 'Lanjut', style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600)),
                          if (_currentPage < 2) ...[const SizedBox(width: 8), const Icon(Icons.chevron_right, color: Colors.white)]
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
