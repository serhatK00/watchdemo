import 'package:flutter/material.dart';
import 'main.dart';

class TemaSecimSayfa extends StatelessWidget {
  const TemaSecimSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tema Seçimi")),
      body: Center(
        child: SingleChildScrollView( // Scrollable yapalım, taşma problemini çözer.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Tema Seçin", style: TextStyle(fontSize: 18)),
              const SizedBox(height: 20),
              Container(
                width: 200, // Butonlar daha küçük olacak şekilde sınırlandırıyoruz.
                child: ElevatedButton(
                  onPressed: () {
                    themeNotifier.value = ThemeMode.light;
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    textStyle: const TextStyle(fontSize: 12),
                    backgroundColor: Colors.blue, // Aydınlık tema için
                  ),
                  child: const Text("Aydınlık Tema"),
                ),
              ),
              const SizedBox(height: 10),
              // Karanlık modda bu butonu sadece beyaz yapalım.
              Container(
                width: 200, // Aynı şekilde genişliği sınırlandırıyoruz.
                child: ValueListenableBuilder<ThemeMode>(
                  valueListenable: themeNotifier,
                  builder: (context, themeMode, _) {
                    return ElevatedButton(
                      onPressed: () {
                        themeNotifier.value = ThemeMode.dark;
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        textStyle: const TextStyle(fontSize: 12),
                        backgroundColor: themeMode == ThemeMode.dark ? Colors.blue : Colors.blue, // Karanlık modda görünür
                        foregroundColor: themeMode == ThemeMode.dark ? Colors.white : Colors.white, // Karanlık modda yazı beyaz olacak
                      ),
                      child: const Text("Karanlık Tema"),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
