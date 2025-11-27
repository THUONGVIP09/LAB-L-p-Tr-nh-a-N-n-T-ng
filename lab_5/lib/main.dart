import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const XyloApp());
}

class XyloApp extends StatelessWidget {
  const XyloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: XylophonePage(),
    );
  }
}

class XylophonePage extends StatelessWidget {
  XylophonePage({super.key});

  final AudioPlayer _player = AudioPlayer();

  Future<void> _playNote(int noteNumber) async {
    // dừng note cũ (nếu có) rồi phát note mới
    await _player.stop();
    await _player.play(AssetSource('sounds/note$noteNumber.wav'));
  }

  Widget _buildKey({
    required Color color,
    required String label,
    required int noteNumber,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(32),
          elevation: 4,
          child: InkWell(
            borderRadius: BorderRadius.circular(32),
            onTap: () => _playNote(noteNumber),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFFFDE0B5); // vàng nhạt
    const bgBottom = Color(0xFFF6B871);
    const titleColor = Color(0xFFB54A0C);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgTop, bgBottom],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text(
                'Xylophone',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Chạm vào từng thanh màu để phát nốt nhạc',
                style: TextStyle(
                  fontSize: 13,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 16),

              // Các phím nhạc
              Expanded(
                child: Column(
                  children: [
                    _buildKey(
                      color: const Color(0xFFF44336),
                      label: 'DO',
                      noteNumber: 1,
                    ),
                    _buildKey(
                      color: const Color(0xFFFF9800),
                      label: 'RE',
                      noteNumber: 2,
                    ),
                    _buildKey(
                      color: const Color(0xFFFFEB3B),
                      label: 'MI',
                      noteNumber: 3,
                    ),
                    _buildKey(
                      color: const Color(0xFF4CAF50),
                      label: 'FA',
                      noteNumber: 4,
                    ),
                    _buildKey(
                      color: const Color(0xFF00BCD4),
                      label: 'SOL',
                      noteNumber: 5,
                    ),
                    _buildKey(
                      color: const Color(0xFF2196F3),
                      label: 'LA',
                      noteNumber: 6,
                    ),
                    _buildKey(
                      color: const Color(0xFF9C27B0),
                      label: 'SI',
                      noteNumber: 7,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
