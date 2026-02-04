import 'dart:math';

import 'package:flutter/material.dart';

class AdimSayar extends StatelessWidget {
  const AdimSayar({super.key});

  @override
  Widget build(BuildContext context) {
    int adimSayisi = Random().nextInt(10000); // örnek veri
    return Scaffold(
      appBar: AppBar(title: const Text('Adım Sayar')),
      body: Center(
        child: Text('Bugün için adım sayısı: $adimSayisi'),
      ),
    );
  }
}
