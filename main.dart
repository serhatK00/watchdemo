import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'menu.dart';

// Global tema kontrolü
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('tr_TR', null);
  runApp(const AkilliSaatApp());
}

class AkilliSaatApp extends StatelessWidget {
  const AkilliSaatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        return MaterialApp(
          title: 'Akıllı Saat Uygulaması',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: currentMode,
          home: const AnaEkran(),
          // 🌐 Gerekli yerelleştirme ayarları:
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('tr', 'TR'),
          ],
        );
      },
    );
  }
}

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  _AnaEkranState createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  DateTime _guncelTarihSaat = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Saatin her saniye güncellenmesini sağlıyoruz.
    _saatGuncelle();
  }

  void _saatGuncelle() {
    // Her saniyede bir _guncelTarihSaat'i güncelliyoruz
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _guncelTarihSaat = DateTime.now();
      });
      _saatGuncelle();
    });
  }

  @override
  Widget build(BuildContext context) {
    final String saat = DateFormat.Hms('tr_TR').format(_guncelTarihSaat);
    final String tarih = DateFormat.yMMMMd('tr_TR').format(_guncelTarihSaat);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueGrey, Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tarih,
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                saat,
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Menu()),
                  );
                },
                child: const Text('Menüye Git'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
