import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DiceHomePage(),
    );
  }
}

class DiceHomePage extends StatefulWidget {
  const DiceHomePage({super.key});

  @override
  State<DiceHomePage> createState() => _DiceHomePageState();
}

class _DiceHomePageState extends State<DiceHomePage> {
  final Random _random = Random();
  int _leftValue = 3;
  int _rightValue = 5;

  void _rollDice() {
    setState(() {
      _leftValue = _random.nextInt(6) + 1;   // 1–6
      _rightValue = _random.nextInt(6) + 1;  // 1–6
    });
  }

  @override
  Widget build(BuildContext context) {
    const bgTop = Color(0xFFFDE0B5);    // vàng nhạt
    const bgBottom = Color(0xFFF6B871); // vàng đậm hơn xíu
    const titleColor = Color(0xFFB54A0C);

    return Scaffold(
      body: GestureDetector(
        onTap: _rollDice, // chạm giữa màn hình là lắc xúc xắc
        child: Container(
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
                  'Dicee',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _AnimatedDice(value: _leftValue),
                        const SizedBox(width: 24),
                        _AnimatedDice(value: _rightValue),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.only(bottom: 24),
                  child: Text(
                    'Chạm vào màn hình để lắc xúc xắc 🎲',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dice có animation nhẹ khi đổi số
class _AnimatedDice extends StatelessWidget {
  final int value;
  const _AnimatedDice({required this.value});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) {
        return RotationTransition(
          turns: Tween<double>(begin: 0.1, end: 0).animate(animation),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: _DiceFace(
        key: ValueKey<int>(value),
        value: value,
      ),
    );
  }
}

/// Vẽ mặt xúc xắc bằng các chấm tròn
class _DiceFace extends StatelessWidget {
  final int value;
  const _DiceFace({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    const diceSize = 120.0;
    const pipColor = Color(0xFFB54A0C);

    // pattern 3x3; true = có chấm
    List<List<bool>> pattern;
    switch (value) {
      case 1:
        pattern = [
          [false, false, false],
          [false, true, false],
          [false, false, false],
        ];
        break;
      case 2:
        pattern = [
          [true, false, false],
          [false, false, false],
          [false, false, true],
        ];
        break;
      case 3:
        pattern = [
          [true, false, false],
          [false, true, false],
          [false, false, true],
        ];
        break;
      case 4:
        pattern = [
          [true, false, true],
          [false, false, false],
          [true, false, true],
        ];
        break;
      case 5:
        pattern = [
          [true, false, true],
          [false, true, false],
          [true, false, true],
        ];
        break;
      case 6:
      default:
        pattern = [
          [true, false, true],
          [true, false, true],
          [true, false, true],
        ];
        break;
    }

    return Container(
      width: diceSize,
      height: diceSize,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            offset: const Offset(0, 6),
            blurRadius: 12,
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(3, (row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (col) {
              final showPip = pattern[row][col];
              return SizedBox(
                width: 20,
                height: 20,
                child: showPip
                    ? const _Pip(color: pipColor)
                    : const SizedBox.shrink(),
              );
            }),
          );
        }),
      ),
    );
  }
}

class _Pip extends StatelessWidget {
  final Color color;
  const _Pip({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
