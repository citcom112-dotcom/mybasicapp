import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

// พิกัดร้านของแต่ละเมนู (ค่าสมมติ ให้แก้เป็นร้านจริง)
const Map<String, String> shops = {
  'ไก่ต้มน้ำปลา': '18.2888, 99.4908',
  'ผัดกะเพราไก่': '18.2901, 99.4925',
  'ต้มยำกุ้ง': '18.2875, 99.4890',
  'บัวลอยเผือก': '18.2915, 99.4950',
  'ข้าวเหนียวมะม่วง': '18.2860, 99.4935',
};

// กล่องแสดงพิกัดปัจจุบัน
class GpsCard extends StatefulWidget {
  const GpsCard({super.key});

  @override
  State<GpsCard> createState() => _GpsCardState();
}

class _GpsCardState extends State<GpsCard> {
  String current = 'กำลังอ่านพิกัด...';

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  void _show(String text) {
    if (mounted) setState(() => current = text);
  }

  Future<void> _getLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _show('กรุณาเปิด GPS');
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _show('ไม่ได้รับอนุญาตใช้ตำแหน่ง');
        return;
      }
      final p = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      _show('${p.latitude}, ${p.longitude}');
    } catch (e) {
      _show('อ่านพิกัดไม่ได้ ลองกดใหม่');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Card(
        margin: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('พิกัดปัจจุบัน: $current'),
              TextButton(
                onPressed: _getLocation,
                child: const Text('อ่านพิกัดอีกครั้ง'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}