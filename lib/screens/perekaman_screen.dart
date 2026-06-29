import 'dart:async';
import 'package:flutter/material.dart';
import 'analisis_screen.dart';

class PerekamanScreen extends StatefulWidget {
  final String modeTitle;
  const PerekamanScreen({super.key, required this.modeTitle});

  @override
  State<PerekamanScreen> createState() => _PerekamanScreenState();
}

class _PerekamanScreenState extends State<PerekamanScreen> {
  bool _isRecording = false; // Status apakah sedang merekam
  int _seconds = 0; // Hitungan detik timer
  Timer? _timer; // Instance timer untuk menghitung waktu

  void _startRecording() {
    setState(() {
      _isRecording = true;
    });
    // Menjalankan timer setiap 1 detik
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  void _stopRecording() {
    _timer?.cancel();
    setState(() {
      _isRecording = false;
      _seconds = 0;
    });
    
    // Pindah langsung ke halaman analisis dengan membawa judul modenya
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AnalisisScreen(modeTitle: widget.modeTitle),
      ),
    );
  }


  // Format detik menjadi 00:00
  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff1A4B6E), Color(0xff096B60)], // Background gradient Figma
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // BARIS ATAS: Tombol Close & Badge Mode
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.modeTitle,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                  ],
                ),

                // BAGIAN TENGAH: TIMER & TOMBOL MIC
                Column(
                  children: [
                    Text(
                      _isRecording ? 'Sedang Merekam' : 'Siap untuk Mulai',
                      style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatTime(_seconds),
                      style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 40),
                    
                    // Tombol Bulat Mic Utama
                    GestureDetector(
                      onTap: _isRecording ? _stopRecording : _startRecording,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.mic, size: 64, color: Color(0xff1A4B6E)),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Gelombang Audio / Text Keterangan Bawah Mic
                    if (_isRecording) ...[
                      // Simulasi Bar Audio Wave saat merekam
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: 4,
                          height: (index % 2 == 0) ? 24 : 14,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.6), borderRadius: BorderRadius.circular(2)),
                        )),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Berbicara dengan jelas dan percaya diri',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ] else ...[
                      const Text(
                        'Ketuk tombol untuk mulai merekam',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ],
                ),

                // BAGIAN BAWAH: TOMBOL KONDISIONAL
                Column(
                  children: [
                    if (!_isRecording)
                      // Tombol Putih "Mulai Merekam"
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton.icon(
                          onPressed: _startRecording,
                          icon: const Icon(Icons.mic, color: Color(0xff1A4B6E)),
                          label: const Text('Mulai Merekam', style: TextStyle(color: Color(0xff1A4B6E), fontWeight: FontWeight.bold, fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      )
                    else
                      // Tombol Orange "Selesai Merekam"
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton.icon(
                          onPressed: _stopRecording,
                          icon: const Icon(Icons.stop, color: Colors.white),
                          label: const Text('Selesai Merekam', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xffFA5A15), // Warna orange Figma
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ),
                    const SizedBox(height: 12),
                    if (_isRecording)
                      const Text(
                        'Durasi minimum: 30 detik',
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
