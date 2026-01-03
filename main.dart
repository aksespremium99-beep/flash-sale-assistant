import 'package:flutter/material.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const FlashSaleApp());
}

class FlashSaleApp extends StatelessWidget {
  const FlashSaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final urlController = TextEditingController();
  final timeController = TextEditingController();
  Timer? timer;
  String status = "Siap menunggu flash sale";

  void startCountdown() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      final now = TimeOfDay.now();
      final nowStr =
          "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

      if (nowStr == timeController.text) {
        launchUrl(
          Uri.parse(urlController.text),
          mode: LaunchMode.externalApplication,
        );
        setState(() => status = "🔥 Flash Sale Dimulai!");
        t.cancel();
      }
    });

    setState(() => status = "⏳ Menunggu...");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flash Sale Assistant")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: urlController,
              decoration: const InputDecoration(labelText: "Link Produk"),
            ),
            TextField(
              controller: timeController,
              decoration: const InputDecoration(
                labelText: "Jam Flash Sale (HH:MM)",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: startCountdown,
              child: const Text("Mulai"),
            ),
            const SizedBox(height: 20),
            Text(status),
          ],
        ),
      ),
    );
  }
}
