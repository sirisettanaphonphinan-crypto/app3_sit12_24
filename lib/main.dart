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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MenuPage(),
    );
  }
}

// ---------------------------------------------------------------
// หน้าเมนู (เริ่มต้นที่หน้านี้)
// ---------------------------------------------------------------
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Calculate1Page(),
                  ),
                );
              },
              icon: const Icon(Icons.crop_square),
              label: const Text('คำนวณ 1'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Calculate2Page(),
                  ),
                );
              },
              icon: const Icon(Icons.water_drop),
              label: const Text('คำนวณ 2'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// หน้าคำนวณ 1 : พื้นที่สี่เหลี่ยม = กว้าง × ยาว
// ---------------------------------------------------------------
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();
  double _area = 0;

  void _calculate() {
    double width = double.tryParse(_widthController.text) ?? 0;
    double height = double.tryParse(_heightController.text) ?? 0;
    setState(() {
      _area = width * height;
    });
  }

  @override
  void dispose() {
    _widthController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณ 1')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _widthController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'ความกว้าง'),
            ),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'ความยาว'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('คำนวณ'),
            ),
            const SizedBox(height: 16),
            Text(
              'พื้นที่ = $_area ตร.หน่วย',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('ย้อนกลับ'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// หน้าคำนวณ 2 : ลูกบาศก์เมตรเป็นลิตร = m³ × 1000
// ---------------------------------------------------------------
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  final _cubicController = TextEditingController();
  double _liters = 0;

  void _calculate() {
    double cubic = double.tryParse(_cubicController.text) ?? 0;
    setState(() {
      _liters = cubic * 1000;
    });
  }

  @override
  void dispose() {
    _cubicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณ 2')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _cubicController,
              keyboardType: TextInputType.number,
              decoration:
              const InputDecoration(labelText: 'ลูกบาศก์เมตร (m³)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('คำนวณ'),
            ),
            const SizedBox(height: 16),
            Text(
              'ผลลัพธ์ = $_liters ลิตร',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('ย้อนกลับ'),
            ),
          ],
        ),
      ),
    );
  }
}