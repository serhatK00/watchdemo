import 'package:flutter/material.dart';
import 'baglanti_kontrol_sayfa.dart';
import 'tarih_saat_sayfa.dart';
import 'tema_secim_sayfa.dart';
import 'dil_ayarlari_sayfa.dart';

class Ayarlar extends StatelessWidget {
  const Ayarlar({super.key});

  Widget _buildButton(BuildContext context, String label, Widget targetPage, {double height = 40}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: SizedBox(
        width: 200,
        height: height,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => targetPage),
            );
          },
          child: Text(label),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Ayarlar", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            _buildButton(context, "Bağlantı Kontrol", const BaglantiKontrolSayfa(), height: 36),
            _buildButton(context, "Tarih ve Saat", const TarihSaatSayfa(), height: 36),
            _buildButton(context, "Tema Seçimi", const TemaSecimSayfa(), height: 40),
            _buildButton(context, "Dil Ayarları", const DilAyarlariSayfa(), height: 36),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
