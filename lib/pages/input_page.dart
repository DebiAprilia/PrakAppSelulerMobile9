// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  String? _selectedCategory;
  double _weightValue = 50; // Default weight 50 kg
  double _heightValue = 165; // Default height 165 cm

  final List<String> _categories = [
    'Anak-anak (5-12 tahun)',
    'Remaja (13-17 tahun)',
    'Dewasa (18+ tahun)',
  ];

  String _selectedGender = 'Laki-laki';

  @override
  void initState() {
    super.initState();
    _weightController.addListener(_updateWeightFromController);
    _heightController.addListener(_updateHeightFromController);
  }

  void _updateWeightFromController() {
    if (_weightController.text.isNotEmpty) {
      double newValue = double.tryParse(_weightController.text) ?? 50;
      if (newValue >= 20 && newValue <= 200) {
        setState(() {
          _weightValue = newValue;
        });
      }
    }
  }

  void _updateHeightFromController() {
    if (_heightController.text.isNotEmpty) {
      double newValue = double.tryParse(_heightController.text) ?? 165;
      if (newValue >= 50 && newValue <= 250) {
        setState(() {
          _heightValue = newValue;
        });
      }
    }
  }

  @override
  void dispose() {
    _weightController.removeListener(_updateWeightFromController);
    _heightController.removeListener(_updateHeightFromController);
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kalkulator BMI",
          style: TextStyle(
            fontFamily: 'Raleway',
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  // Nama Lengkap
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 5,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Mohon isi data ini';
                        }
                        return null;
                      },
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap',
                        hintText: 'Masukkan nama...',
                        prefixIcon: Icon(
                          Icons.person,
                          color: Colors.blue.shade700,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      textCapitalization: TextCapitalization.words,
                    ),
                  ),
                  SizedBox(height: 20),

                  // Gambar Gender dengan animasi
                  _buildGenderImage(),
                  SizedBox(height: 20),

                  // Input Berat Badan (tanpa icon timbangan)
                  _buildWeightScale(),
                  SizedBox(height: 20),

                  // Input Tinggi Badan dengan Penggaris Horizontal
                  _buildHeightScale(),
                  SizedBox(height: 20),

                  // Kategori Usia (diletakkan di bawah gambar orang)
                  _buildCategoryDropdown(),
                  SizedBox(height: 20),

                  // Tombol Hitung
                  _buildCalculateButton(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenderImage() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Jenis Kelamin',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildGenderOption('Laki-laki', Icons.male, Colors.blue),
              _buildGenderOption('Perempuan', Icons.female, Colors.pink),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGenderOption(String gender, IconData icon, Color color) {
    bool isSelected = _selectedGender == gender;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? color : Colors.grey),
            SizedBox(width: 8),
            Text(
              gender,
              style: TextStyle(
                color: isSelected ? color : Colors.grey.shade700,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightScale() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Berat Badan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              // Tanpa icon timbangan, langsung slider
              Expanded(
                child: Column(
                  children: [
                    Slider(
                      value: _weightValue,
                      min: 20,
                      max: 200,
                      divisions: 180,
                      activeColor: Colors.blue.shade700,
                      inactiveColor: Colors.grey.shade300,
                      onChanged: (value) {
                        setState(() {
                          _weightValue = value;
                          _weightController.text = value.round().toString();
                        });
                      },
                    ),
                    TextFormField(
                      controller: _weightController,
                      decoration: InputDecoration(
                        suffixText: 'kg',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (value) {
                        if (value.isNotEmpty) {
                          double newValue = double.tryParse(value) ?? 20;
                          if (newValue >= 20 && newValue <= 200) {
                            setState(() {
                              _weightValue = newValue.clamp(20, 200);
                            });
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeightScale() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tinggi Badan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 15),
          // Penggaris Horizontal
          Container(
            margin: EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                // Penggaris Horizontal
                Container(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 201, // 50 sampai 250 cm
                    itemBuilder: (context, index) {
                      int cmValue = 50 + index;
                      bool isMajorTick = cmValue % 10 == 0;
                      bool isMediumTick = cmValue % 5 == 0 && !isMajorTick;

                      return Container(
                        width: isMajorTick ? 40 : (isMediumTick ? 20 : 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (isMajorTick)
                              Text('$cmValue', style: TextStyle(fontSize: 10)),
                            Container(
                              height: isMajorTick
                                  ? 20
                                  : (isMediumTick ? 12 : 8),
                              width: 1,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10),
                // Slider tinggi
                Slider(
                  value: _heightValue,
                  min: 50,
                  max: 250,
                  divisions: 200,
                  activeColor: Colors.blue.shade700,
                  inactiveColor: Colors.grey.shade300,
                  onChanged: (value) {
                    setState(() {
                      _heightValue = value;
                      _heightController.text = value.round().toString();
                    });
                  },
                ),
                // Indikator tinggi saat ini
                Container(
                  margin: EdgeInsets.only(top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('50 cm', style: TextStyle(fontSize: 12)),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_heightValue.round()} cm',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ),
                      Text('250 cm', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _heightController,
                  decoration: InputDecoration(
                    suffixText: 'cm',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      double newValue = double.tryParse(value) ?? 165;
                      if (newValue >= 50 && newValue <= 250) {
                        setState(() {
                          _heightValue = newValue.clamp(50, 250);
                        });
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kategori Usia',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 10),
          DropdownButtonFormField<String>(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Mohon isi data ini';
              }
              return null;
            },
            value: _selectedCategory,
            decoration: InputDecoration(
              labelText: 'Pilih kategori usia',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.grey.shade50,
            ),
            hint: Text('Pilih kategori...'),
            items: _categories.map((category) {
              return DropdownMenuItem(value: category, child: Text(category));
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCategory = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCalculateButton() {
    return GestureDetector(
      onTap: () {
        if (_formKey.currentState!.validate()) {
          final nama = _nameController.text;
          final berat = double.parse(_weightController.text);
          final tinggi = double.parse(_heightController.text) / 100;
          final bmi = berat / (tinggi * tinggi);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultPage(
                nama: nama,
                bmi: bmi,
                gender: _selectedGender,
                kategori: _selectedCategory ?? 'Dewasa',
              ),
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [Colors.blue.shade600, Colors.blue.shade800],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.shade300.withOpacity(0.5),
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        width: double.infinity,
        height: 55,
        child: Center(
          child: Text(
            "Hitung BMI",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}
