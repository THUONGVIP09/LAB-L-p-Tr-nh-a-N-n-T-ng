import 'package:flutter/material.dart';

void main() {
  runApp(const DestiniApp());
}

class DestiniApp extends StatelessWidget {
  const DestiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DestiniPage(),
    );
  }
}

/// Model 1 “nút” trong cây truyện
class StoryNode {
  final String storyText;
  final String choice1;
  final int next1;
  final String? choice2;
  final int? next2;

  const StoryNode({
    required this.storyText,
    required this.choice1,
    required this.next1,
    this.choice2,
    this.next2,
  });
}

class DestiniPage extends StatefulWidget {
  const DestiniPage({super.key});

  @override
  State<DestiniPage> createState() => _DestiniPageState();
}

class _DestiniPageState extends State<DestiniPage> {
  // Màu “thương hiệu” giống các lab trước
  static const Color bgTop = Color(0xFFFDE0B5);
  static const Color bgBottom = Color(0xFFF6B871);
  static const Color primaryText = Color(0xFFB54A0C);

  int _currentIndex = 0;

  // Cây truyện
  final List<StoryNode> _story = const [
    StoryNode(
      storyText:
          'Đêm khuya, bạn đang đứng một mình ở bến xe vắng. '
          'Một chiếc ô tô lạ dừng lại, tài xế thò đầu ra hỏi: '
          '“Em đi đâu để anh cho quá giang?”.',
      choice1: 'Leo lên xe, biết đâu người tốt.',
      next1: 1,
      choice2: 'Từ chối, đặt xe công nghệ cho an toàn.',
      next2: 2,
    ),
    StoryNode(
      storyText:
          'Bạn lên xe. Tài xế bật nhạc lớn, chạy vào con đường vắng không đèn. '
          'Anh ta nói rằng biết một đường tắt sẽ nhanh hơn.',
      choice1: 'Tin tưởng, tiếp tục im lặng ngồi.',
      next1: 3,
      choice2: 'Thấy không ổn, yêu cầu dừng xe để xuống.',
      next2: 4,
    ),
    StoryNode(
      storyText:
          'Bạn đặt xe công nghệ. Tài xế đến đúng biển số, có app, có định vị '
          'và chạy đường chính. Bạn về nhà an toàn sau 15 phút.',
      choice1: 'Kết thúc 1: An toàn là trên hết. Chơi lại từ đầu.',
      next1: 0,
    ),
    StoryNode(
      storyText:
          'Xe chạy mãi vào đường tối. Bạn bắt đầu thấy sợ. Đột nhiên xe dừng, '
          'tài xế quay lại mỉm cười: “Tới nơi rồi!”. '
          'Hoá ra bạn đã ngủ quên, anh ấy vừa đưa bạn về đúng địa chỉ nhà.',
      choice1: 'Kết thúc 2: Đôi khi lo xa cũng không thừa. Chơi lại.',
      next1: 0,
    ),
    StoryNode(
      storyText:
          'Bạn yêu cầu dừng xe. Thái độ tài xế bắt đầu khó chịu nhưng vẫn tấp vào lề. '
          'Bạn xuống xe, bật định vị, gọi xe khác ở chỗ đông người hơn.',
      choice1: 'Đi bộ ra khu sáng đèn rồi gọi xe mới.',
      next1: 5,
      choice2: 'Gọi người thân đến đón luôn cho chắc.',
      next2: 6,
    ),
    StoryNode(
      storyText:
          'Bạn ra khu đông người, có cửa hàng còn mở cửa. '
          'Xe mới đến, bạn về nhà an toàn. Sau đó bạn đánh giá 1 sao cho tài xế ban nãy.',
      choice1: 'Kết thúc 3: Trực giác tốt cứu mình. Chơi lại nào.',
      next1: 0,
    ),
    StoryNode(
      storyText:
          'Bạn gọi người thân đến đón. Trong lúc chờ, bạn đứng ngay trước cửa hàng sáng đèn. '
          'Người nhà đến, hai người cùng về. Câu chuyện trở thành bài học cho cả gia đình.',
      choice1: 'Kết thúc 4: Có người thân vẫn yên tâm hơn. Chơi lại.',
      next1: 0,
    ),
  ];

  void _choose(int index) {
    final StoryNode node = _story[_currentIndex];
    int? next;

    if (index == 1) {
      next = node.next1;
    } else {
      next = node.next2;
    }

    if (next == null) return;

    setState(() {
      _currentIndex = next!;
    });
  }

  @override
  Widget build(BuildContext context) {
    final StoryNode current = _story[_currentIndex];

    final bool hasSecondChoice = current.choice2 != null && current.next2 != null;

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
                  'Destiny Story',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Hãy chọn hành động và xem câu chuyện rẽ sang hướng nào!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: primaryText,
                  ),
                ),
                const SizedBox(height: 24),

                // Card hiển thị câu chuyện
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 16,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SingleChildScrollView(
                        child: Text(
                          current.storyText,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Choice 1
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _choose(1),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE53935), // đỏ cam
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: Text(
                      current.choice1,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Choice 2 (ẩn khi node kết thúc chỉ có nút chơi lại)
                if (hasSecondChoice)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _choose(2),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E88E5), // xanh dương
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      child: Text(
                        current.choice2!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
