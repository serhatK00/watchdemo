import 'package:flutter/material.dart';
import 'dart:async';

class EgzersizTakip extends StatefulWidget {
  const EgzersizTakip({super.key});

  @override
  State<EgzersizTakip> createState() => _EgzersizTakipState();
}

class _EgzersizTakipState extends State<EgzersizTakip> {
  bool isTracking = false;
  int seconds = 0;
  late Timer timer;
  String aktifSpor = '';

  void startTracking(String sporAdi) {
    setState(() {
      isTracking = true;
      aktifSpor = sporAdi;
      seconds = 0;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        seconds++;
      });
    });
  }

  void stopTracking() {
    timer.cancel();
    setState(() {
      isTracking = false;
    });
  }

  double hesaplaKalori(int saniye) {
    return (saniye / 60) * 6.5; // örnek kalori hesabı
  }

  @override
  void dispose() {
    if (isTracking) timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Egzersiz Takip')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (!isTracking) ...[
              ElevatedButton(
                onPressed: () => startTracking('Futbol'),
                child: const Text('Futbol'),
              ),
              ElevatedButton(
                onPressed: () => startTracking('Basketbol'),
                child: const Text('Basketbol'),
              ),
              ElevatedButton(
                onPressed: () => startTracking('Koşu'),
                child: const Text('Koşu'),
              ),
            ] else ...[
              Text('Aktif Spor: $aktifSpor'),
              Text('Süre: ${seconds ~/ 60} dakika ${seconds % 60} saniye'),
              Text('Yakılan Kalori: ${hesaplaKalori(seconds).toStringAsFixed(2)} kcal'),
              ElevatedButton(
                onPressed: stopTracking,
                child: const Text('Durdur'),
              )
            ]
          ],
        ),
      ),
    );
  }
}
