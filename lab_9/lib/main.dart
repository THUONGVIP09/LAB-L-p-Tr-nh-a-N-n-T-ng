import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(const ClimaApp());
}

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  static const Color bgTop = Color(0xFFFDE0B5);
  static const Color bgBottom = Color(0xFFF6B871);
  static const Color primaryText = Color(0xFFB54A0C);

  final TextEditingController _cityController = TextEditingController();

  bool _isLoading = false;
  String? _city;
  double? _temp;
  String? _description;
  String? _iconCode;
  String? _error;

  // bro giữ nguyên cái key này như đang dùng
  final String _apiKey = '6c4d527c315aac6511e92d3e7a6cb67b';

  /// Lấy theo tên thành phố
  Future<void> _getWeatherByCity() async {
    final cityName = _cityController.text.trim();
    if (cityName.isEmpty) return;

    FocusScope.of(context).unfocus();

    // Dùng Uri.https để encode tên city & build URL chuẩn
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {
        'q': cityName,        // ví dụ: Da Nang
        'appid': _apiKey,
        'units': 'metric',
        'lang': 'vi',
      },
    );

    print('CALL CITY URL: $uri');

    await _fetchWeather(uri);
  }

  /// Lấy theo vị trí hiện tại
  Future<void> _getWeatherByLocation() async {
    FocusScope.of(context).unfocus();
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _error = 'Dịch vụ vị trí đang tắt.';
      });
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _error = 'App không được cấp quyền vị trí.';
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _error = 'Quyền vị trí bị từ chối vĩnh viễn trong cài đặt.';
      });
      return;
    }

    final Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low,
    );

    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {
        'lat': pos.latitude.toString(),
        'lon': pos.longitude.toString(),
        'appid': _apiKey,
        'units': 'metric',
        'lang': 'vi',
      },
    );

    print('CALL GEO URL: $uri');

    await _fetchWeather(uri);
  }

  /// Gọi API & parse dữ liệu
  Future<void> _fetchWeather(Uri uri) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final res = await http.get(uri);
      print('STATUS: ${res.statusCode}');
      print('BODY: ${res.body}');

      if (res.statusCode != 200) {
        setState(() {
          _error =
              'Không lấy được dữ liệu (mã ${res.statusCode}).\n${res.body}';
        });
        return;
      }

      final data = jsonDecode(res.body) as Map<String, dynamic>;
      setState(() {
        _city = data['name'] as String?;
        _temp = (data['main']['temp'] as num).toDouble();
        _description = (data['weather'][0]['description'] as String?) ?? '';
        _iconCode = data['weather'][0]['icon'] as String?;
      });
    } catch (e) {
      setState(() {
        _error = 'Lỗi kết nối: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _getIconUrl(String code) =>
      'https://openweathermap.org/img/wn/${code}@2x.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [bgTop, bgBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 8),
                const Text(
                  'Clima',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tra cứu thời tiết theo tên thành phố\nhoặc dùng vị trí hiện tại',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: primaryText,
                  ),
                ),
                const SizedBox(height: 20),

                // ô nhập + nút
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cityController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: 'Nhập tên thành phố (ví dụ: Da Nang)',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _getWeatherByCity,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryText,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        'Get',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Dùng vị trí hiện tại',
                      onPressed: _isLoading ? null : _getWeatherByLocation,
                      icon: const Icon(Icons.my_location),
                      color: primaryText,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Card kết quả
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.96),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: _isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : _buildResultContent(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultContent() {
    if (_error != null) {
      return Center(
        child: Text(
          _error!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.red,
            fontSize: 15,
          ),
        ),
      );
    }

    if (_city == null || _temp == null) {
      return const Center(
        child: Text(
          'Chưa có dữ liệu.\nHãy nhập tên thành phố hoặc dùng vị trí hiện tại.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: Colors.black54),
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (_iconCode != null)
          Image.network(
            _getIconUrl(_iconCode!),
            width: 90,
            height: 90,
          ),
        const SizedBox(height: 8),
        Text(
          _city ?? '',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: _WeatherScreenState.primaryText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${_temp!.toStringAsFixed(1)} °C',
          style: const TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _description?.toUpperCase() ?? '',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black54,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
