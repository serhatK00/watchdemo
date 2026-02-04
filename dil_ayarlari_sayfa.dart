import 'package:flutter/material.dart';

class DilAyarlariSayfa extends StatelessWidget {
  const DilAyarlariSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dil Ayarları", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                print("Dil Türkçe olarak ayarlandı.");
              },
              child: const Text("Türkçe"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                print("Dil İngilizce olarak ayarlandı.");
              },
              child: const Text("English"),
            ),
          ],
        ),
      ),
    );
  }
}
