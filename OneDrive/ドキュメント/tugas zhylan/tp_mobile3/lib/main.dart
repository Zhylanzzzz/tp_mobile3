import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator BMI',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
        colorSchemeSeed: const Color(0xFF536DFE),
      ),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final TextEditingController _bbController =
      TextEditingController();

  final TextEditingController _tbController =
      TextEditingController();

  double? _hasilBMI;
  String _keterangan = 'Hasil BMI akan muncul di sini';
  String _gender = 'Laki-laki';

  void _logikaBMI() {
    final double? bb =
        double.tryParse(_bbController.text);

    final double? tb =
        double.tryParse(_tbController.text);

    if (bb == null || tb == null || bb <= 0 || tb <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan berat dan tinggi badan yang valid!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final double tbInMeter = tb / 100;
    final double bmi = bb / (tbInMeter * tbInMeter);

    String keterangan;

    if (bmi < 18.5) {
      keterangan = 'Berat Badan Kurang';
    } else if (bmi < 25) {
      keterangan = 'Berat Badan Normal';
    } else if (bmi < 30) {
      keterangan = 'Berat Badan Berlebih';
    } else {
      keterangan = 'Obesitas';
    }

    setState(() {
      _hasilBMI = bmi;
      _keterangan = keterangan;
    });
  }

  void _resetBMI() {
    setState(() {
      _bbController.clear();
      _tbController.clear();
      _hasilBMI = null;
      _keterangan = 'Hasil BMI akan muncul di sini';
    });
  }

  Color _warnaHasil() {
    if (_hasilBMI == null) {
      return Colors.blueGrey;
    }

    if (_hasilBMI! < 18.5) {
      return Colors.orange;
    } else if (_hasilBMI! < 25) {
      return Colors.green;
    } else if (_hasilBMI! < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  Widget _inputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFE1E5EF),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFF536DFE),
            width: 2,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bbController.dispose();
    _tbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator BMI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF536DFE),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF536DFE),
                          Color(0xFF798BFF),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.monitor_weight_outlined,
                          color: Colors.white,
                          size: 55,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Body Mass Index',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Hitung indeks massa tubuh Anda '
                          'dengan mudah.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Jenis Kelamin',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          avatar: const Icon(Icons.male),
                          label: const Text('Laki-laki'),
                          selected: _gender == 'Laki-laki',
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _gender = 'Laki-laki';
                                _hasilBMI = null;
                                _keterangan =
                                    'Hasil BMI akan muncul di sini';
                              });
                            }
                          },
                          selectedColor: const Color(0xFFB9C8FF),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: ChoiceChip(
                          avatar: const Icon(Icons.female),
                          label: const Text('Perempuan'),
                          selected: _gender == 'Perempuan',
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _gender = 'Perempuan';
                                _hasilBMI = null;
                                _keterangan =
                                    'Hasil BMI akan muncul di sini';
                              });
                            }
                          },
                          selectedColor: const Color(0xFFFFC5DD),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // INPUT BERAT BADAN
                  const Text(
                    'Berat Badan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _inputField(
                    label: 'Berat Badan (Kg)',
                    hint: 'Contoh: 60',
                    icon: Icons.monitor_weight,
                    controller: _bbController,
                  ),

                  const SizedBox(height: 20),

                  // INPUT TINGGI BADAN
                  const Text(
                    'Tinggi Badan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _inputField(
                    label: 'Tinggi Badan (Cm)',
                    hint: 'Contoh: 170',
                    icon: Icons.height,
                    controller: _tbController,
                  ),

                  const SizedBox(height: 25),

                  // TOMBOL HITUNG
                  SizedBox(
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _logikaBMI,
                      icon: const Icon(Icons.calculate),
                      label: const Text(
                        'Hitung BMI',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF536DFE),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 55,
                    child: OutlinedButton.icon(
                      onPressed: _resetBMI,
                      icon: const Icon(Icons.refresh),
                      label: const Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.redAccent,
                        side: const BorderSide(
                          color: Colors.redAccent,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'HASIL PERHITUNGAN BMI',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Icon(
                          _gender == 'Laki-laki'
                              ? Icons.male
                              : Icons.female,
                          size: 45,
                          color: _gender == 'Laki-laki'
                              ? Colors.blue
                              : Colors.pink,
                        ),

                        Text(
                          'BMI $_gender',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          _hasilBMI?.toStringAsFixed(1) ?? '--',
                          style: TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                            color: _warnaHasil(),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: _warnaHasil().withOpacity(0.12),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            _keterangan,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _warnaHasil(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // INFORMASI KATEGORI
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kategori BMI',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text('Kurang berat badan : < 18.5'),
                        SizedBox(height: 8),
                        Text('Normal : 18.5 - 24.9'),
                        SizedBox(height: 8),
                        Text('Berat berlebih : 25 - 29.9'),
                        SizedBox(height: 8),
                        Text('Obesitas : >= 30'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'BMI Calculator App',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}