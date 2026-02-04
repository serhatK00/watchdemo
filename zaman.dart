import 'package:flutter/material.dart';
import 'alarm_sayfa.dart';
import 'kronometre_sayfa.dart';

class Zaman extends StatelessWidget {
  const Zaman({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Zaman', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                textStyle: const TextStyle(fontSize: 14),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AlarmSayfa()));
              },
              child: const Text("Alarm Kur"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                textStyle: const TextStyle(fontSize: 14),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const KronometreSayfa()));
              },
              child: const Text("Kronometre"),
            ),
          ],
        ),
      ),
    );
  }
}
