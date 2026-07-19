import 'package:flutter/material.dart';

class RideSummaryScreen extends StatelessWidget {
  final double distance;
  final int duration;
  final double averageSpeed;
  final double maxSpeed;
  final double calories;

  const RideSummaryScreen({
    super.key,
    required this.distance,
    required this.duration,
    required this.averageSpeed,
    required this.maxSpeed,
    required this.calories,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081120),
        centerTitle: true,
        title: const Text(
          "Ride Summary",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            const Icon(
              Icons.emoji_events,
              color: Colors.amber,
              size: 90,
            ),

            const SizedBox(height: 20),

            const Text(
              "Ride Completed!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            buildTile("Distance", "${distance.toStringAsFixed(2)} km"),
            buildTile("Duration", "$duration sec"),
            buildTile("Average Speed", "${averageSpeed.toStringAsFixed(2)} km/h"),
            buildTile("Maximum Speed", "${maxSpeed.toStringAsFixed(2)} km/h"),
            buildTile("Calories", "${calories.toStringAsFixed(0)} kcal"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB6FF3B),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "DONE",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildTile(String title, String value) {
    return Card(
      color: const Color(0xFF111B2C),

      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: Text(
          value,
          style: const TextStyle(
            color: Color(0xFFB6FF3B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}