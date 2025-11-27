import 'package:flutter/material.dart';

void main() {
  runApp(const BmiApp());
}

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BmiCalculatorScreen(),
    );
  }
}

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  static const Color bgTop = Color(0xFFFDE0B5);
  static const Color bgBottom = Color(0xFFF6B871);
  static const Color primaryText = Color(0xFFB54A0C);

  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmi;
  String _category = '';
  String _description = '';

  void _calculateBmi() {
    final String hText =
        _heightController.text.trim().replaceAll(',', '.'); // hỗ trợ 1,75
    final String wText = _weightController.text.trim().replaceAll(',', '.');

    final double? heightCm = double.tryParse(hText);
    final double? weightKg = double.tryParse(wText);

    if (heightCm == null || weightKg == null || heightCm <= 0 || weightKg <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập chiều cao và cân nặng hợp lệ.')),
      );
      return;
    }

    final double heightM = heightCm / 100.0;
    final double bmi = weightKg / (heightM * heightM);

    String category;
    String description;

    if (bmi < 18.5) {
      category = 'GẦY';
      description = 'Bạn đang nhẹ cân. Hãy ăn uống đầy đủ hơn và tham khảo bác sĩ nếu cần.';
    } else if (bmi < 25) {
      category = 'BÌNH THƯỜNG';
      description = 'Chỉ số BMI của bạn nằm trong khoảng lý tưởng. Tiếp tục duy trì lối sống lành mạnh!';
    } else if (bmi < 30) {
      category = 'THỪA CÂN';
      description =
          'Bạn đang thừa cân nhẹ. Tập thể dục đều và chú ý chế độ ăn sẽ giúp cải thiện.';
    } else {
      category = 'BÉO PHÌ';
      description =
          'Chỉ số BMI khá cao. Bạn nên tham khảo ý kiến bác sĩ để có kế hoạch giảm cân phù hợp.';
    }

    setState(() {
      _bmi = bmi;
      _category = category;
      _description = description;
    });
  }

  void _reset() {
    setState(() {
      _heightController.clear();
      _weightController.clear();
      _bmi = null;
      _category = '';
      _description = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // chạm ngoài để ẩn bàn phím
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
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
                    'BMI CALCULATOR',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Nhập chiều cao (cm) và cân nặng (kg) để tính BMI',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: primaryText,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Card nhập liệu
                  _RoundedCard(
                    child: Column(
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.height, color: primaryText),
                            SizedBox(width: 8),
                            Text(
                              'Chiều cao (cm)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: primaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _heightController,
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            hintText: 'Ví dụ: 170',
                            filled: true,
                            fillColor: Colors.orange.shade50,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: const [
                            Icon(Icons.monitor_weight, color: primaryText),
                            SizedBox(width: 8),
                            Text(
                              'Cân nặng (kg)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: primaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _weightController,
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            hintText: 'Ví dụ: 65',
                            filled: true,
                            fillColor: Colors.orange.shade50,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Card kết quả
                  Expanded(
                    child: _RoundedCard(
                      child: _bmi == null
                          ? const Center(
                              child: Text(
                                'Chưa có kết quả.\nHãy nhập dữ liệu và bấm TÍNH BMI.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black54,
                                ),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  'KẾT QUẢ CỦA BẠN',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: primaryText,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _category,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _bmi!.toStringAsFixed(1),
                                  style: const TextStyle(
                                    fontSize: 52,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'BMI chuẩn: 18.5 – 24.9 kg/m²',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _description,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    height: 1.4,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Nút tính toán
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _calculateBmi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryText,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'TÍNH BMI',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _reset,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: primaryText, width: 1.4),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'XÓA DỮ LIỆU',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: primaryText,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable Card bo góc + shadow
class _RoundedCard extends StatelessWidget {
  final Widget child;

  const _RoundedCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.97),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}
