import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/taxi_fare_calculator.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final TextEditingController _distanceController = TextEditingController();
  final TextEditingController _trafficController = TextEditingController();

  double _totalFare = 0.0;

  @override
  void dispose() {
    _distanceController.dispose();
    _trafficController.dispose();
    super.dispose();
  }

  void _calculate() {
    final String distanceText = _distanceController.text.trim();
    final String trafficText = _trafficController.text.trim();

    final double? distance = double.tryParse(distanceText);
    final double? traffic = double.tryParse(trafficText);

    if (distanceText.isEmpty ||
        trafficText.isEmpty ||
        distance == null ||
        traffic == null ||
        distance < 0 ||
        traffic < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFF44336),
          content: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.amber),
              const SizedBox(width: 10),
              Text(
                'กรุณากรอกข้อมูลให้ครบถ้วน',
                style: GoogleFonts.kanit(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      );
      return;
    }

    setState(() {
      _totalFare = TaxiFareCalculator.calculateFare(
        distanceKm: distance,
        trafficMinutes: traffic,
      );
    });
  }

  void _clearFields() {
    _distanceController.clear();
    _trafficController.clear();
    setState(() {
      _totalFare = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFC400),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Taxi Fare',
          style: GoogleFonts.kanit(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Image.asset(
                'assets/images/taxi_logo.png',
                width: 150,
                height: 150,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'คำนวณค่าโดยสารแท็กซี่',
              textAlign: TextAlign.center,
              style: GoogleFonts.kanit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'ระยะทาง (กิโลเมตร) 🛣️',
              style: GoogleFonts.kanit(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _distanceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.kanit(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'กรุณากรอกระยะทาง',
                hintStyle: GoogleFonts.kanit(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'เวลารถติด (นาที) ⏰',
              style: GoogleFonts.kanit(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _trafficController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.kanit(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'กรุณากรอกเวลารถติด',
                hintStyle: GoogleFonts.kanit(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFC400),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'คำนวณค่าโดยสาร',
                style: GoogleFonts.kanit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _clearFields,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9E9E9E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'ยกเลิก',
                style: GoogleFonts.kanit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0B8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'ค่าโดยสารแท็กซี่',
                    style: GoogleFonts.kanit(
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _totalFare.toStringAsFixed(2),
                    style: GoogleFonts.kanit(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFFF5238),
                    ),
                  ),
                  Text(
                    'บาท',
                    style: GoogleFonts.kanit(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
