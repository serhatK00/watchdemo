import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TarihSaatSayfa extends StatefulWidget {
  const TarihSaatSayfa({super.key});

  @override
  _TarihSaatSayfaState createState() => _TarihSaatSayfaState();
}

class _TarihSaatSayfaState extends State<TarihSaatSayfa> {
  DateTime _seciliTarihSaat = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tarih ve Saat Ayarları")),
      body: SingleChildScrollView(  // Kaydırılabilir alan eklendi
        child: Padding(
          padding: const EdgeInsets.all(16.0),  // Padding ekleyerek daha düzgün bir görünüm sağladık
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,  // Sol tarafa hizaladık
            children: [
              // Anlık tarih bilgisini kaldırdık, sadece butonlar var
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final DateTime? secilenTarih = await showDatePicker(
                    context: context,
                    initialDate: _seciliTarihSaat,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                    locale: const Locale('tr', 'TR'),
                  );
                  if (secilenTarih != null) {
                    setState(() {
                      _seciliTarihSaat = DateTime(
                        secilenTarih.year,
                        secilenTarih.month,
                        secilenTarih.day,
                        _seciliTarihSaat.hour,
                        _seciliTarihSaat.minute,
                      );
                    });
                  }
                },
                child: const Text("Tarih Ayarları"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final TimeOfDay? secilenSaat = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(_seciliTarihSaat),
                  );
                  if (secilenSaat != null) {
                    setState(() {
                      _seciliTarihSaat = DateTime(
                        _seciliTarihSaat.year,
                        _seciliTarihSaat.month,
                        _seciliTarihSaat.day,
                        secilenSaat.hour,
                        secilenSaat.minute,
                      );
                    });
                  }
                },
                child: const Text("Saat Ayarları"),
              ),
              const SizedBox(height: 40),  // Butonlar arasına daha fazla boşluk ekledik
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, _seciliTarihSaat);  // Kaydetme ve geri dönme işlemi
                },
                child: const Text("Kaydet ve Geri Dön"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
