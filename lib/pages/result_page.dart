// ignore_for_file: prefer_const_constructors, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

class ResultPage extends StatelessWidget {
  final String nama, gender, kategori;
  final double bmi;

  const ResultPage({
    required this.nama,
    required this.bmi,
    required this.gender,
    required this.kategori,
    super.key,
  });

  String _getKategori() {
    if (bmi < 18.5) return 'Kekurangan Berat Badan';
    if (bmi >= 18.5 && bmi <= 22.9) return 'Normal (Sehat)';
    if (bmi >= 23.0 && bmi <= 24.9) return 'Kelebihan Berat Badan';
    if (bmi >= 25.0 && bmi <= 29.9) return 'Obesitas Tingkat 1';
    return 'Obesitas Tingkat 2';
  }

  String _getSaran() {
    if (bmi < 18.5) {
      return '🍗 Tingkatkan asupan nutrisi dan konsultasi dengan dokter gizi';
    } else if (bmi >= 18.5 && bmi <= 22.9) {
      return '✅ Pertahankan pola makan sehat dan olahraga teratur';
    } else if (bmi >= 23.0 && bmi <= 24.9) {
      return '⚠️ Kurangi makanan berlemak dan perbanyak aktivitas fisik';
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      return '🏥 Segera konsultasi ke dokter, atur diet dan olahraga intensif';
    } else {
      return '🚨 Butuh penanganan medis segera, konsultasi ke dokter spesialis';
    }
  }

  String _getSubSaran() {
    if (bmi < 18.5) {
      return '💡 Coba konsumsi makanan tinggi protein dan karbohidrat kompleks';
    } else if (bmi >= 18.5 && bmi <= 22.9) {
      return '💪 Lanjutkan kebiasaan baik ini! Jaga pola tidur dan kelola stres';
    } else if (bmi >= 23.0 && bmi <= 24.9) {
      return '🚶 Mulai jalan kaki 30 menit setiap hari';
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      return '🏋️ Konsultasi dengan pelatih fitness untuk program yang tepat';
    } else {
      return '🩺 Pemeriksaan kesehatan rutin sangat disarankan';
    }
  }

  Color _getWarnaUtama() {
    if (bmi < 18.5) return Colors.orange.shade700;
    if (bmi >= 18.5 && bmi <= 22.9) return Colors.green.shade600;
    if (bmi >= 23.0 && bmi <= 24.9) return Colors.amber.shade700;
    if (bmi >= 25.0 && bmi <= 29.9) return Colors.deepOrange.shade700;
    return Colors.red.shade700;
  }

  Color _getWarnaBackground() {
    if (bmi < 18.5) return Colors.orange.shade50;
    if (bmi >= 18.5 && bmi <= 22.9) return Colors.green.shade50;
    if (bmi >= 23.0 && bmi <= 24.9) return Colors.amber.shade50;
    if (bmi >= 25.0 && bmi <= 29.9) return Colors.deepOrange.shade50;
    return Colors.red.shade50;
  }

  IconData _getIcon() {
    if (bmi < 18.5) return Icons.fastfood;
    if (bmi >= 18.5 && bmi <= 22.9) return Icons.emoji_emotions;
    if (bmi >= 23.0 && bmi <= 24.9) return Icons.warning_amber;
    if (bmi >= 25.0 && bmi <= 29.9) return Icons.healing;
    return Icons.emergency;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hasil BMI", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: _getWarnaUtama(),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_getWarnaBackground(), Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Animasi confetti untuk kategori normal
              if (bmi >= 18.5 && bmi <= 22.9) _buildConfetti(),

              // Kartu Profil
              _buildProfileCard(),

              SizedBox(height: 20),

              // Kartu BMI Utama
              _buildBMICard(),

              SizedBox(height: 20),

              // Indikator Visual BMI Range
              _buildBMIIndicator(),

              SizedBox(height: 20),

              // Saran Kesehatan
              _buildHealthTips(),

              SizedBox(height: 20),

              // Tips Tambahan
              _buildAdditionalTips(),

              SizedBox(height: 20),

              // Tombol Aksi
              _buildActionButtons(context),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConfetti() {
    return Container(
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.celebration, color: Colors.green, size: 40),
          Icon(Icons.stars, color: Colors.amber, size: 30),
          Icon(Icons.celebration, color: Colors.green, size: 40),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: _getWarnaUtama().withOpacity(0.2),
            child: Icon(
              gender == 'Laki-laki' ? Icons.male : Icons.female,
              size: 40,
              color: _getWarnaUtama(),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "$gender • $kategori",
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getWarnaUtama().withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_getIcon(), color: _getWarnaUtama(), size: 30),
          ),
        ],
      ),
    );
  }

  Widget _buildBMICard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_getWarnaUtama(), _getWarnaUtama().withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: _getWarnaUtama().withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Nilai BMI Anda",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "${bmi.toStringAsFixed(1)}",
            style: TextStyle(
              fontSize: 65,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [Shadow(blurRadius: 5, color: Colors.black26)],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _getKategori(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _getWarnaUtama(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBMIIndicator() {
    double position = 0;
    if (bmi < 18.5)
      position = (bmi - 10) / 8.5; // 10-18.5
    else if (bmi <= 22.9)
      position = 0.5 + (bmi - 18.5) / 4.4; // 18.5-22.9
    else if (bmi <= 24.9)
      position = 0.7 + (bmi - 22.9) / 2; // 22.9-24.9
    else if (bmi <= 29.9)
      position = 0.8 + (bmi - 24.9) / 5; // 24.9-29.9
    else
      position = 0.95 + (bmi - 29.9) / 10; // 29.9+

    position = position.clamp(0.0, 1.0);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 8)],
      ),
      child: Column(
        children: [
          Text(
            "Rentang BMI",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, Constraints) {
              return Stack(
                children: [
                  Container(
                    height: 12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange,
                          Colors.green,
                          Colors.yellow.shade700,
                          Colors.deepOrange,
                          Colors.red,
                        ],
                        stops: [0.28, 0.43, 0.5, 0.6, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: position * (MediaQuery.of(context).size.width - 72),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(color: _getWarnaUtama(), width: 3),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 4),
                        ],
                      ),
                      child: Icon(Icons.arrow_drop_down, size: 16),
                    ),
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Kurus", style: TextStyle(fontSize: 10)),
              Text("Normal", style: TextStyle(fontSize: 10)),
              Text("Overweight", style: TextStyle(fontSize: 10)),
              Text("Obesitas", style: TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthTips() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb, color: _getWarnaUtama(), size: 28),
              SizedBox(width: 10),
              Text(
                "Saran Kesehatan",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(
            _getSaran(),
            style: TextStyle(fontSize: 15, height: 1.5),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getWarnaUtama().withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: _getWarnaUtama(), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(_getSubSaran(), style: TextStyle(fontSize: 13)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdditionalTips() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.fitness_center, color: Colors.blue.shade700),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "💡 Tips: Konsultasikan hasil BMI ini dengan tenaga kesehatan profesional untuk rekomendasi yang lebih personal.",
              style: TextStyle(fontSize: 12, color: Colors.blue.shade800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: Center(
                  child: Text(
                    "Hitung Ulang",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 15),
        ],
      ),
    );
  }
}
