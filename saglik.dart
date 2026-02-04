import 'package:flutter/material.dart';
import 'egzersiz_takip_sayfa.dart';
import 'nabiz_olcer_sayfa.dart';
import 'adim_sayar_sayfa.dart';

class Saglik extends StatelessWidget {
  const Saglik({super.key});

  Widget _buildButton(BuildContext context, String label, Widget targetPage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: SizedBox(
        width: 200,
        height: 40, // Buton boyutu küçültüldü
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
        title: const Text(
          "Sağlık",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView( // overflow hatası kesin olarak engelleniyor
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              children: [
                _buildButton(context, "Adım Sayar", const AdimSayar()),
                _buildButton(context, "Nabız Ölçer", const NabizOlcerSayfa()),
                _buildButton(context, "Egzersiz Takip", const EgzersizTakip()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
