import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const Magic8BallApp());
}

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Magic8BallScreen(),
    );
  }
}

class Magic8BallScreen extends StatefulWidget {
  const Magic8BallScreen({super.key});

  @override
  State<Magic8BallScreen> createState() => _Magic8BallScreenState();
}

class _Magic8BallScreenState extends State<Magic8BallScreen> {
  final Random _random = Random();

  final List<String> _answers = [
    'Chắc chắn rồi 😎',
    'Không đâu bro 🙅‍♂️',
    'Có thể lắm 🤔',
    'Hỏi lại sau nha ⏳',
    'Cơ hội rất thấp...',
    'Tỉ lệ khá cao đó!',
    'Tin vào bản thân đi 💪',
    'Không nên làm lúc này',
  ];

  late String _currentAnswer;

  @override
  void initState() {
    super.initState();
    _currentAnswer = 'Chạm để hỏi 🔮';
  }

  void _shakeBall() {
    setState(() {
      _currentAnswer = _answers[_random.nextInt(_answers.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFFFDE0B5); // vàng nhạt
    const bgBottom = Color(0xFFF6B871);
    const primaryText = Color(0xFFB54A0C);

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
              'Magic 8 Ball',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: primaryText,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Đặt câu hỏi trong đầu rồi chạm vào quả cầu',
              style: TextStyle(
                fontSize: 13,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 24),

            // Quả cầu + animation nhẹ
            Expanded(
              child: Center(
                child: GestureDetector(
                  onTap: _shakeBall,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: Tween<double>(begin: 0.9, end: 1)
                            .animate(animation),
                        child: child,
                      );
                    },
                    child: _MagicBall(
                      key: ValueKey<String>(_currentAnswer),
                      answer: _currentAnswer,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Nút bấm
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: ElevatedButton(
                onPressed: _shakeBall,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryText,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'HỎI LẠI LẦN NỮA',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),    );
  }
}

/// Widget vẽ quả cầu 8 bằng pure Flutter
class _MagicBall extends StatelessWidget {
  final String answer;

  const _MagicBall({super.key, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: 260,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            Color(0xFF444444),
            Color(0xFF111111),
          ],
          center: Alignment.topLeft,
          radius: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 150,
          height: 150,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Color(0xFF2D6BCF),
                Color(0xFF051A3A),
              ],
              center: Alignment.topCenter,
              radius: 1.0,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  answer,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
