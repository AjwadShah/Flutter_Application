import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081120),
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection("users")
            .doc(user!.uid)
            .get(),

        builder: (context, userSnapshot) {
          if (!userSnapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          var userData =
              userSnapshot.data!.data() as Map<String, dynamic>;

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection("users")
                .doc(user.uid)
                .collection("rides")
                .snapshots(),

            builder: (context, rideSnapshot) {

              if (!rideSnapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              double totalDistance = 0;
              double totalCalories = 0;
              double highestSpeed = 0;
              int totalDuration = 0;

              for (var doc in rideSnapshot.data!.docs) {

                var ride = doc.data() as Map<String, dynamic>;

                totalDistance += ride["distance"];
                totalCalories += ride["calories"];
                totalDuration += (ride["duration"] as num).toInt();

                if (ride["maxSpeed"] > highestSpeed) {
                  highestSpeed = ride["maxSpeed"];
                }
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [

                    const CircleAvatar(
                      radius: 55,
                      backgroundColor: Color(0xFFB6FF3B),
                      child: Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      userData["name"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      userData["email"],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 35),

                    buildCard(
                      "Total Rides",
                      rideSnapshot.data!.docs.length.toString(),
                    ),

                    buildCard(
                      "Total Distance",
                      "${totalDistance.toStringAsFixed(2)} km",
                    ),

                    buildCard(
                      "Total Calories",
                      "${totalCalories.toStringAsFixed(0)} kcal",
                    ),

                    buildCard(
                      "Highest Speed",
                      "${highestSpeed.toStringAsFixed(2)} km/h",
                    ),

                    buildCard(
                      "Ride Time",
                      "${(totalDuration ~/ 60)} min",
                    ),

                    TextButton(
                    onPressed: () {



                      Navigator.push(
                       context,
                      MaterialPageRoute(
                           builder: (context) => const LoginScreen(),
                                  ), );

                      
                    },
                    child: Text(
                      "Log Out",
                      style: const TextStyle(
                        color: Color(0xFFB6FF3B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget buildCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF111B2C),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFB6FF3B),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}