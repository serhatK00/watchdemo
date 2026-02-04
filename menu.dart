import 'package:flutter/material.dart';
import 'saglik.dart';
import 'ayarlar.dart';
import 'muzik_sayfa.dart';
import 'bildirimler_sayfa.dart';
import 'zaman.dart';
import 'cagri_kontrol_sayfa.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menü'),
        backgroundColor: Colors.black87,
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIconWithLabel(context, Icons.music_note, 'Müzik', Colors.green, const MuzikSayfa()),
                _buildIconWithLabel(context, Icons.notifications, 'Bildirimler', Colors.yellow, const BildirimlerSayfa()),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIconWithLabel(context, Icons.settings, 'Ayarlar', Colors.grey, const Ayarlar()),
                _buildIconWithLabel(context, Icons.favorite, 'Sağlık', Colors.red, const Saglik()),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIconWithLabel(context, Icons.access_time, 'Zaman', Colors.blue, const Zaman()),
                _buildIconWithLabel(context, Icons.phone, 'Çağrı\nKontrol', Colors.teal, const CagriKontrolSayfa()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithLabel(BuildContext context, IconData icon, String label, Color color, Widget targetPage) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Icon(icon, size: 24, color: Colors.white),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => targetPage));
              },
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

