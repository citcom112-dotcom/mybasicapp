import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart'; // ใช้เปิดลิงก์ YouTube

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CookingVideoPage(),
    );
  }
}

// ==================== หน้าหลัก ====================
class CookingVideoPage extends StatelessWidget {
  const CookingVideoPage({super.key});

  // ลิงก์ YouTube
  static const String youtubeUrl =
      'https://youtube.com/shorts/wJCbO8IYoZA?si=qYL1WGM5Cp0dCt5W';
  // ลิงก์รูปปกวิดีโอ
  static const String thumbnailUrl =
      'https://img.youtube.com/vi/wJCbO8IYoZA/hqdefault.jpg';

  // ฟังก์ชันเปิด YouTube
  Future<void> _launchYouTube() async {
    final Uri url = Uri.parse(youtubeUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('ไม่สามารถเปิด URL ได้: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('วิดีโอการทำอาหาร')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              // ---------- อาหารคาว ----------
              const VideoCard(
                title: 'ไก่ต้มน้ำปลา',
                assetPath: 'assets/food1.mp4',
              ),

              const Divider(height: 40),

              // ---------- อาหารหวาน ----------
              const VideoCard(
                title: 'บัวลอยเผือก',
                assetPath: 'assets/food2.mp4',
              ),

              const Divider(height: 40),

              // ---------- ลิงก์ YouTube ----------
              const Text(
                'ดูเพิ่มเติมบน YouTube',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: _launchYouTube, // กดที่รูปเพื่อเปิด YouTube
                child: Image.network(
                  thumbnailUrl,
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _launchYouTube,
                child: const Text('เปิด YouTube'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== วิดีโอจาก assets + ปุ่ม Play/Pause ====================
class VideoCard extends StatefulWidget {
  final String title;
  final String assetPath;

  const VideoCard({super.key, required this.title, required this.assetPath});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // โหลดวิดีโอจาก assets
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });
    // ให้เล่นวนซ้ำ
    _controller.setLooping(true);
  }

  @override
  void dispose() {
    _controller.dispose(); // เคลียร์เมมโมรี
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          widget.title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        // แสดงวิดีโอ (จำกัดความกว้างสูงสุด 400)
        _isInitialized
            ? ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
              )
            : const CircularProgressIndicator(),

        const SizedBox(height: 10),

        // ปุ่ม Play / Pause
        ElevatedButton(
          onPressed: () {
            setState(() {
              if (_controller.value.isPlaying) {
                _controller.pause();
              } else {
                _controller.play();
              }
            });
          },
          child: Text(
            _controller.value.isPlaying ? 'หยุด (Pause)' : 'เล่น (Play)',
          ),
        ),
      ],
    );
  }
}
