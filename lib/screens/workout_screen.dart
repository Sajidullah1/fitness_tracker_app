import 'package:flutter/material.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {

    List workouts = [
      "Push Ups",
      "Squats",
      "Running",
      "Cycling",
      "Yoga",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Workout Plans"),
      ),
      body: ListView.builder(
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(workouts[index]),
            ),
          );
        },
      ),
    );
  }
}