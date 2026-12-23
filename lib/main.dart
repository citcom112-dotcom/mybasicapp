import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart'; // ใช้เปิดลิงก์ YouTube
import 'gps_card.dart';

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
      bottomNavigationBar: const GpsCard(), // กล่องพิกัด GPS
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              // ---------- อาหารคาว ----------
              const Text(
                'อาหารคาว',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              for (final menu in const [
                (
                  'ไก่ต้มน้ำปลา',
                  'assets/food1.mp4',
                  '1. ต้มน้ำ ใส่ตะไคร้ หอมแดง และรากผักชี\n'
                      '2. ใส่น้ำปลาและน้ำตาลเล็กน้อย\n'
                      '3. ใส่ไก่ ต้มไฟอ่อนจนสุกนุ่ม\n'
                      '4. ปิดไฟ พักไก่ในน้ำต้มให้เข้าเนื้อ แล้วหั่นเสิร์ฟ',
                ),
                (
                  'ผัดกะเพราไก่',
                  'assets/food2.mp4',
                  '1. โขลกพริกกับกระเทียม\n'
                      '2. ตั้งกระทะใส่น้ำมัน ผัดพริกกระเทียมให้หอม\n'
                      '3. ใส่ไก่สับ ผัดจนสุก\n'
                      '4. ปรุงด้วยน้ำมันหอย ซีอิ๊ว น้ำปลา และน้ำตาล\n'
                      '5. ใส่ใบกะเพรา ผัดเร็วๆ แล้วปิดไฟ',
                ),
                (
                  'ต้มยำกุ้ง',
                  'assets/food3.mp4',
                  '1. ต้มน้ำ ใส่ข่า ตะไคร้ และใบมะกรูด\n'
                      '2. ใส่เห็ด ต้มจนเดือด\n'
                      '3. ใส่กุ้ง ต้มจนกุ้งสุก\n'
                      '4. ใส่น้ำพริกเผาและน้ำปลา\n'
                      '5. ปิดไฟ ใส่น้ำมะนาว พริกสด และผักชี',
                ),
              ]) ...[
                VideoCard(title: menu.$1, assetPath: menu.$2, recipe: menu.$3),
                const SizedBox(height: 20),
              ],

              const Divider(height: 40),

              // ---------- อาหารหวาน ----------
              const Text(
                'อาหารหวาน',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              for (final menu in const [
                (
                  'บัวลอยเผือก',
                  'assets/food4.mp4',
                  '1. นึ่งเผือกให้สุก แล้วบดให้ละเอียด\n'
                      '2. นวดเผือกกับแป้งข้าวเหนียวและน้ำ แล้วปั้นเป็นลูกเล็กๆ\n'
                      '3. ต้มลูกบัวลอยจนลอย ตักพักในน้ำเย็น\n'
                      '4. ตั้งกะทิกับน้ำตาลและเกลือ ใช้ไฟอ่อน\n'
                      '5. ใส่ลูกบัวลอยลงในกะทิ แล้วตักเสิร์ฟ',
                ),
                (
                  'ข้าวเหนียวมะม่วง',
                  'assets/food5.mp4',
                  '1. แช่ข้าวเหนียวอย่างน้อย 3 ชั่วโมง แล้วนึ่งให้สุก\n'
                      '2. อุ่นกะทิกับน้ำตาลและเกลือจนละลาย\n'
                      '3. เทกะทิใส่ข้าวเหนียวร้อนๆ คนแล้วปิดฝาพักไว้\n'
                      '4. ปอกมะม่วงสุก หั่นเป็นชิ้น\n'
                      '5. จัดเสิร์ฟ ราดหัวกะทิ โรยถั่วทอง',
                ),
              ]) ...[
                VideoCard(title: menu.$1, assetPath: menu.$2, recipe: menu.$3),
                const SizedBox(height: 20),
              ],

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

// ==================== วิดีโอจาก assets + ปุ่ม Play/Pause + วิธีทำ ====================
class VideoCard extends StatefulWidget {
  final String title;
  final String assetPath;
  final String recipe;

  const VideoCard({
    super.key,
    required this.title,
    required this.assetPath,
    required this.recipe,
  });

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
        if (!mounted) return;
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
        Text('📍 พิกัดร้าน: ${shops[widget.title]}'), // พิกัดของแต่ละเมนู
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

        // วิธีทำ (กดเพื่อเปิด/ปิด)
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ExpansionTile(
            title: const Text('วิธีทำ'),
            childrenPadding: const EdgeInsets.all(16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.recipe,
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),
            ],
          ),
        ),
      ],
    );
  }
}