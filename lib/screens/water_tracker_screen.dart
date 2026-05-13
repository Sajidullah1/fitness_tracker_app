import 'package:flutter/material.dart';

class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  State<WaterTrackerScreen> createState() =>
      _WaterTrackerScreenState();
}

class _WaterTrackerScreenState
    extends State<WaterTrackerScreen> {

  int glasses = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Water Tracker"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.water_drop,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            Text(
              "$glasses Glasses",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  glasses++;
                });
              },
              child: const Text("Add Water"),
            )
          ],
        ),
      ),
    );
  }
}