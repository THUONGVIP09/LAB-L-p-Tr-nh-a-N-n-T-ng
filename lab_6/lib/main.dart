import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const QuizPage(),
    );
  }
}

// Model câu hỏi
class QuizQuestion {
  final String text;
  final bool answer;
  const QuizQuestion(this.text, this.answer);
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // Danh sách câu hỏi demo
  final List<QuizQuestion> _questions = const [
    QuizQuestion('Loài chim cánh cụt không thể bay nhưng bơi rất giỏi.', true),
    QuizQuestion('Mặt Trăng tự phát sáng giống như Mặt Trời.', false),
    QuizQuestion('Việt Nam nằm ở châu Á.', true),
    QuizQuestion('Số nguyên tố là số chia hết cho 1 và chính nó.', true),
    QuizQuestion('Biển chết có độ mặn thấp hơn nước biển bình thường.', false),
    QuizQuestion('1 giờ có 3600 giây.', true),
    QuizQuestion('Con người có 3 quả tim.', false),
    QuizQuestion('Nước sôi ở 100°C (ở áp suất thường).', true),
  ];

  int _currentIndex = 0;
  int _score = 0;
  final List<Icon> _scoreIcons = [];

  static const Color bgTop = Color(0xFFFDE0B5);
  static const Color bgBottom = Color(0xFFF6B871);
  static const Color primaryText = Color(0xFFB54A0C);

  void _checkAnswer(bool userAnswer) {
    final correctAnswer = _questions[_currentIndex].answer;
    final bool isLastQuestion = _currentIndex == _questions.length - 1;

    setState(() {
      if (userAnswer == correctAnswer) {
        _score++;
        _scoreIcons.add(const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 22,
        ));
      } else {
        _scoreIcons.add(const Icon(
          Icons.cancel,
          color: Colors.red,
          size: 22,
        ));
      }

      if (!isLastQuestion) {
        _currentIndex++;
      }
    });

    if (isLastQuestion) {
      _showFinishDialog();
    }
  }

  void _showFinishDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'Hoàn thành quiz! 🎉',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Điểm của bạn: $_score / ${_questions.length}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _resetQuiz();
              },
              child: const Text('Làm lại'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _scoreIcons.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentIndex];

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
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 8),
                const Text(
                  'Quizzler',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),

                // Thanh thông tin: câu số mấy + điểm
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Câu: ${_currentIndex + 1}/${_questions.length}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: primaryText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Điểm: $_score',
                      style: const TextStyle(
                        fontSize: 14,
                        color: primaryText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Card câu hỏi
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 14,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        question.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Nút Đúng
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _checkAnswer(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: const Text(
                      'Đúng',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Nút Sai
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _checkAnswer(false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: const Text(
                      'Sai',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Dòng icon kết quả từng câu
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: _scoreIcons,
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
