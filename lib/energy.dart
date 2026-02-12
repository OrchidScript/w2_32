import 'package:flutter/material.dart';

class PotentialEnergy extends StatefulWidget {
  const PotentialEnergy({super.key});

  @override
  State<PotentialEnergy> createState() => PotentialEnergyState();
}

class PotentialEnergyState extends State<PotentialEnergy> {
  double _mass = 0;
  double _height = 0;
  double _result = 0;

  final TextEditingController _massCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();

  void _calEnergy() {
    setState(() {
      _mass = double.tryParse(_massCtrl.text) ?? 0;
      _height = double.tryParse(_heightCtrl.text) ?? 0;
      _result = _mass * 9.8 * _height;
    });

    FocusScope.of(context).unfocus();
  }

  void _reset() {
    setState(() {
      _massCtrl.clear();
      _heightCtrl.clear();
      _mass = 0;
      _height = 0;
      _result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "คำนวณพลังงานศักย์โน้มถ่วง",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Colors.deepPurple.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 30,
                    horizontal: 20,
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "พลังงานศักย์โน้มถ่วง (Ep)",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${_result.toStringAsFixed(2)} J",
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "สูตร: Ep = mgh (g ≈ 9.8)",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "กรอกข้อมูล",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: _massCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: "มวล (m)",
                  hintText: "หน่วยเป็นกิโลกรัม (kg)",
                  prefixIcon: const Icon(Icons.fitness_center),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _heightCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: "ความสูง (h)",
                  hintText: "หน่วยเป็นเมตร (m)",
                  prefixIcon: const Icon(Icons.height),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _calEnergy,
                icon: const Icon(Icons.calculate, color: Colors.white),
                label: const Text(
                  "คำนวณผลลัพธ์",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
              ),

              const SizedBox(height: 15),

              // ปุ่มรีเซ็ตค่า
              TextButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.refresh),
                label: const Text("ล้างค่าใหม่"),
                style: TextButton.styleFrom(foregroundColor: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
