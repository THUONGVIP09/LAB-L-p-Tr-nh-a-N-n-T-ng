import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileCardScreen(),
    );
  }
}

class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const peachLight = Color(0xFFFDE0B5); // nền cam nhạt
    const peachDark = Color(0xFFF6B871);  // cam đậm hơn xíu
    const primaryText = Color(0xFFB54A0C); // màu chữ nâu cam
    const primaryBtn = Color(0xFFB54A0C);

    return Scaffold(
      backgroundColor: peachLight,
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  peachLight,
                  peachDark,
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 24),

                // Ảnh đại diện tròn – bro tự đổi path ảnh
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/lab2.jpg', // đổi theo ảnh của bro
                      fit: BoxFit.cover,
                      width: 110,
                      height: 110,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Tên
                const Text(
                  'Lê Thị Hoài Thương',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 12),

                // Nút / thẻ chức danh
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  decoration: BoxDecoration(
                    color: primaryBtn,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Text(
                    'Flutter Development',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Khối thông tin bên dưới
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.phone,
                          iconColor: Colors.red,
                          text: '0399613807', // Số điện thoại
                        ),
                        _StripeSeparator(),
                        _InfoRow(
                          icon: Icons.location_on,
                          iconColor: Colors.red,
                          text: 'Đà Nẵng, Việt Nam', // Địa chỉ
                        ),
                        _StripeSeparator(),
                        _InfoRow(
                          icon: Icons.cake,
                          iconColor: Colors.red,
                          text: 'Tuổi: 23', // Tuổi
                        ),
                        _StripeSeparator(),
                        _InfoRow(
                          icon: Icons.work_outline,
                          iconColor: Colors.red,
                          text: 'Kinh nghiệm: 1+ năm Flutter', // Kinh nghiệm
                        ),
                        SizedBox(height: 24),
                      ],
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;

  const _InfoRow({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFFB54A0C),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StripeSeparator extends StatelessWidget {
  const _StripeSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      width: double.infinity,
      color: Color(0xFFFDE0B5), // dải cam nhạt giữa các hàng
    );
  }
}
