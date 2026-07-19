import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  Widget buildStatCard(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF111C2E),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFFB6FF3B), size: 28),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF081120),
      appBar: AppBar(
        backgroundColor: const Color(0xFF081120),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Statistics',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .collection('rides')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          double totalDistance = 0;
          double totalCalories = 0;
          double totalAverageSpeed = 0;
          double maxSpeed = 0;
          int totalDuration = 0;
          final totalRides = docs.length;

          for (final doc in docs) {
            final ride = doc.data();
            totalDistance += (ride['distance'] ?? 0).toDouble();
            totalCalories += (ride['calories'] ?? 0).toDouble();
            totalAverageSpeed += (ride['averageSpeed'] ?? 0).toDouble();
            totalDuration = totalDuration + ((ride['duration'] as num?)?.toInt() ?? 0);
            final rideMaxSpeed = (ride['maxSpeed'] ?? 0).toDouble();
            if (rideMaxSpeed > maxSpeed) {
              maxSpeed = rideMaxSpeed;
            }
          }

          final averageSpeed = totalRides > 0 ? totalAverageSpeed / totalRides : 0.0;
          var weeklyProgress = totalDistance / 100;
          if (weeklyProgress > 1) {
            weeklyProgress = 1;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Cycling Progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Track your overall performance.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111C2E),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Weekly Goal',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: weeklyProgress,
                        minHeight: 10,
                        backgroundColor: Colors.white12,
                        valueColor: const AlwaysStoppedAnimation(Color(0xFFB6FF3B)),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${(weeklyProgress * 100).toStringAsFixed(0)}% Completed',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    buildStatCard(Icons.route, 'Distance', '${totalDistance.toStringAsFixed(2)} KM'),
                    const SizedBox(width: 20),
                    buildStatCard(Icons.speed, 'Avg Speed', '${averageSpeed.toStringAsFixed(1)} KM/H'),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    buildStatCard(Icons.flash_on, 'Max Speed', '${maxSpeed.toStringAsFixed(1)} KM/H'),
                    const SizedBox(width: 20),
                    buildStatCard(Icons.local_fire_department, 'Calories', totalCalories.toStringAsFixed(0)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    buildStatCard(Icons.directions_bike, 'Rides', totalRides.toString()),
                    const SizedBox(width: 20),
                    buildStatCard(Icons.timer, 'Ride Time', '${(totalDuration / 3600).toStringAsFixed(1)} hrs'),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  'Achievements',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111C2E),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      if (totalRides >= 1)
                        const ListTile(
                          leading: Icon(Icons.star, color: Color(0xFFB6FF3B)),
                          title: Text('First Ride Completed', style: TextStyle(color: Colors.white)),
                        ),
                      if (totalDistance >= 100)
                        const ListTile(
                          leading: Icon(Icons.route, color: Color(0xFFB6FF3B)),
                          title: Text('100 KM Completed', style: TextStyle(color: Colors.white)),
                        ),
                      if (totalRides >= 20)
                        const ListTile(
                          leading: Icon(Icons.emoji_events, color: Color(0xFFB6FF3B)),
                          title: Text('20 Rides Finished', style: TextStyle(color: Colors.white)),
                        ),
                      if (maxSpeed >= 30)
                        const ListTile(
                          leading: Icon(Icons.bolt, color: Color(0xFFB6FF3B)),
                          title: Text('Speed Master (30 KM/H)', style: TextStyle(color: Colors.white)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
 