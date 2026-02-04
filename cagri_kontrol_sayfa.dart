import 'package:flutter/material.dart';

class CagriKontrolSayfa extends StatelessWidget {
  const CagriKontrolSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Çağrı Kontrol'),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCallButton(Icons.call, Colors.green, 'Çağrı Başlat'),
            const SizedBox(width: 30),
            _buildCallButton(Icons.call_end, Colors.red, 'Çağrı Bitir'),
          ],
        ),
      ),
    );
  }

  Widget _buildCallButton(IconData icon, Color color, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: Icon(icon, color: Colors.white),
            onPressed: () {
              // Şimdilik boş, ileride çağrı işlevi eklenebilir
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
