import 'package:flutter/material.dart';

class AlarmSayfa extends StatefulWidget {
  const AlarmSayfa({super.key});

  @override
  State<AlarmSayfa> createState() => _AlarmSayfaState();
}

class _AlarmSayfaState extends State<AlarmSayfa> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  String _alarmText = "";

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.grey[900],
              hourMinuteTextStyle: const TextStyle(fontSize: 20, color: Colors.white),
              dayPeriodTextStyle: const TextStyle(color: Colors.white),
              dialHandColor: Colors.blue,
              entryModeIconColor: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
        _alarmText = "Alarm kuruldu: ${_selectedTime.format(context)}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Alarm", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _selectTime(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                textStyle: const TextStyle(fontSize: 14),
              ),
              child: const Text("Saat Seç", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            Text(
              _alarmText,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
