import 'package:flutter/material.dart';

class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({super.key});

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  // controllers
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  // toggle values
  bool isKg = true;
  String heightUnit = "cm";

  // result
  double? _bmi;
  String _category = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Weight input
            const Text("Weight"),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Enter weight",
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ToggleButtons(
                  isSelected: [isKg, !isKg],
                  onPressed: (index) {
                    setState(() => isKg = index == 0);
                  },
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text("kg"),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text("lb"),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Height input
            const Text("Height"),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: "Enter height in $heightUnit",
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: heightUnit,
                  items: const [
                    DropdownMenuItem(value: "cm", child: Text("cm")),
                    DropdownMenuItem(value: "m", child: Text("m")),
                    DropdownMenuItem(value: "ft", child: Text("ft")),
                  ],
                  onChanged: (val) {
                    setState(() => heightUnit = val!);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Calculate button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateBMI,
                child: const Text("Calculate"),
              ),
            ),

            const SizedBox(height: 20),

            // Result card
            if (_bmi != null)
              Card(
                color: _getCategoryColor(),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "BMI: ${_bmi!.toStringAsFixed(1)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Chip(
                        backgroundColor: Colors.white,
                        label: Text(
                          _category,
                          style: TextStyle(
                            color: _getCategoryColor(),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _calculateBMI() {
    final weight = double.tryParse(_weightController.text);
    final height = double.tryParse(_heightController.text);

    if (weight == null || height == null) return;

    double heightInMeters;

    switch (heightUnit) {
      case "cm":
        heightInMeters = height / 100;
        break;
      case "ft":
        heightInMeters = height * 0.3048;
        break;
      default:
        heightInMeters = height;
    }

    double weightInKg = isKg ? weight : weight * 0.453592;
    double bmi = weightInKg / (heightInMeters * heightInMeters);

    setState(() {
      _bmi = bmi;
      _category = _getBMICategory(bmi);
    });
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Color _getCategoryColor() {
    if (_bmi == null) return Colors.grey;
    if (_bmi! < 18.5) return Colors.blue;
    if (_bmi! < 25) return Colors.green;
    if (_bmi! < 30) return Colors.orange;
    return Colors.red;
  }
}
