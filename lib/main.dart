import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void _launchFood1() async {
    final Uri url = Uri.parse(
      'https://youtu.be/noQTuNaSItI?si=AM3HRsrz4wNxlzyg',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Cannot open the URL: $url');
    }
  }

  void _launchFood2() async {
    final Uri url = Uri.parse(
      'https://youtu.be/N4W0Z8nTY6U?si=8Hl7mlmt_pVvs4tQ',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Cannot open the URL: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Food Video'),
          backgroundColor: const Color.fromARGB(255, 205, 2, 2),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // อาหารคาว
                const Text(
                  'วิดีโอสอนทำผัดกระเพรา',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: _launchFood1,
                  child: Image.network(
                    'https://i.postimg.cc/vBvDw2Wt/Screenshot-2026-12-22-093510.png',
                    width: 300,
                    height: 200,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _launchFood1,
                  child: const Text('เปิด YouTube'),
                ),

                const SizedBox(height: 30),

                // อาหารหวาน
                const Text(
                  'วิดีโอสอนทำบัวลอย',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: _launchFood2,
                  child: Image.network(
                    'https://i.postimg.cc/pXchdS3C/Screenshot-2026-12-22-093408.png',
                    width: 300,
                    height: 200,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _launchFood2,
                  child: const Text('เปิด YouTube'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
