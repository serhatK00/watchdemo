import 'package:flutter/material.dart';

class BaglantiKontrolSayfa extends StatelessWidget {
  const BaglantiKontrolSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bağlantı Kontrolü")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  // hiçbir işlem yapmıyor
                },
                child: const Text("Wi-Fi"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // hiçbir işlem yapmıyor
                },
                child: const Text("Bluetooth"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
