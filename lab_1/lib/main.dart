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
      home: const RichFamilyScreen(),
    );
  }
}

class RichFamilyScreen extends StatelessWidget {
  const RichFamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const peachColor = Color(0xFFFBD5A4); // màu cam nhạt ở trên & dưới

    return Scaffold(
      backgroundColor: peachColor,
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: peachColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                // Thanh tiêu đề
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  alignment: Alignment.center,
                  child: const Text(
                    'I AM RICH',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                // Vùng hình minh họa
                Expanded(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 372 / 806, // tỉ lệ gần giống ảnh bro gửi
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            'assets/lab1.jpg', // đổi path theo ý bro
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Thanh màu phía dưới
                Container(
                  height: 80,
                  decoration: const BoxDecoration(
                    color: peachColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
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
