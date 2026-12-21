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
      appBar: AppBar(
        title: const Text('เมนู'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ขั้นที่ 3: ปุ่มไปหน้าคำนวณ 1
              SizedBox(
                width: 220,
                child: ElevatedButton.icon(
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
              ),
              const SizedBox(height: 12),
              // ขั้นที่ 7: ปุ่มไปหน้าคำนวณ 2
              SizedBox(
                width: 220,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Calculate2Page(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.change_history),
                  label: const Text('คำนวณ 2'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// หน้าคำนวณ 1 : พื้นที่สี่เหลี่ยม (กว้าง x ยาว)
// ---------------------------------------------------------------
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // ขั้นที่ 4: ตัวแปร
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();
  double _area = 0;

  // ขั้นที่ 5: ฟังก์ชันคำนวณ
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
      appBar: AppBar(
        title: const Text('คำนวณ 1'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _widthController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ความกว้าง',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ความยาว',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('คำนวณ'),
            ),
            const SizedBox(height: 12),
            Text(
              'พื้นที่ = $_area ตร.หน่วย',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 12),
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
// หน้าคำนวณ 2 : ตัวอย่างโจทย์ข้อ 1 "พื้นที่สี่เหลี่ยมคางหมู"
// สูตร (ด้านหน้า + ด้านหลัง) / 2 x สูง
// *** ถ้าได้โจทย์ข้ออื่น ให้แก้เฉพาะจุดที่มีคอมเมนต์ "แก้ตรงนี้" ***
// ---------------------------------------------------------------
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // แก้ตรงนี้: ชื่อ/จำนวนช่องกรอกให้ตรงกับโจทย์
  final _frontController = TextEditingController();
  final _backController = TextEditingController();
  final _heightController = TextEditingController();
  double _result = 0;

  void _calculate() {
    double front = double.tryParse(_frontController.text) ?? 0;
    double back = double.tryParse(_backController.text) ?? 0;
    double height = double.tryParse(_heightController.text) ?? 0;
    setState(() {
      // แก้ตรงนี้: สูตรคำนวณ
      _result = (front + back) / 2 * height;
    });
  }

  @override
  void dispose() {
    _frontController.dispose();
    _backController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณ 2'), // แก้ตรงนี้: ชื่อหัวข้อ
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _frontController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ด้านหน้า', // แก้ตรงนี้
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _backController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ด้านหลัง', // แก้ตรงนี้
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'สูง', // แก้ตรงนี้
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('คำนวณ'),
            ),
            const SizedBox(height: 12),
            Text(
              'พื้นที่ = $_result ตร.หน่วย', // แก้ตรงนี้: ข้อความผลลัพธ์
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 12),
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