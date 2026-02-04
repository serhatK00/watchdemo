import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class NabizOlcerSayfa extends StatefulWidget {
  const NabizOlcerSayfa({super.key});

  @override
  State<NabizOlcerSayfa> createState() => _NabizOlcerSayfaState();
}

class _NabizOlcerSayfaState extends State<NabizOlcerSayfa> {
  bool _olcumBasladi = false;
  String _nabizDegeri = "";

  void _baslatOlcum() {
    setState(() {
      _olcumBasladi = true;
      _nabizDegeri = "Ölçüm yapılıyor...";
    });

    Timer(const Duration(seconds: 60), () {
      setState(() {
        _nabizDegeri = "${Random().nextInt(40) + 60} bpm"; // 60-100 arası
        _olcumBasladi = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nabız Ölçer')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  textStyle: const TextStyle(fontSize: 14),
                ),
                onPressed: _olcumBasladi ? null : _baslatOlcum,
                child: const Text('Nabız Ölçümünü Başlat'),
              ),
              const SizedBox(height: 20),
              Text(
                _nabizDegeri,
                style: const TextStyle(fontSize: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
