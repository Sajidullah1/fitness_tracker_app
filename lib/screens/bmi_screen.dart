import 'package:flutter/material.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {

  final weightController = TextEditingController();
  final heightController = TextEditingController();

  double bmi = 0;

  void calculateBMI() {

    double weight = double.parse(weightController.text);
    double height =
        double.parse(heightController.text) / 100;

    setState(() {
      bmi = weight / (height * height);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Weight (kg)",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Height (cm)",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: calculateBMI,
              child: const Text("Calculate"),
            ),

            const SizedBox(height: 30),

            Text(
              bmi == 0
                  ? "Your BMI"
                  : bmi.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}