import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'speed_screen.dart';
import 'stats_screen.dart';
import 'profile_screen.dart';
import 'ride_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 125, 255, 4),
        elevation: 0,

        title: const Text(
          "CycleTrack",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFB6FF3B),
              child: IconButton(
                icon: const Icon(
                  Icons.person,
                  color: Colors.black,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      body:  StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection("users")
      .doc(user!.uid)
      .collection("rides")
      .orderBy("date", descending: true)
      .limit(1)
      .snapshots(),

  builder: (context, snapshot) {

    double distance = 0;
    double calories = 0;
    double averageSpeed = 0;
    int duration = 0;

    if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {

      final ride =
          snapshot.data!.docs.first.data() as Map<String, dynamic>;

      distance = (ride["distance"] ?? 0).toDouble();
      calories = (ride["calories"] ?? 0).toDouble();
      averageSpeed = (ride["averageSpeed"] ?? 0).toDouble();
      duration = (ride["duration"] ?? 0).toInt();
    }

    return SingleChildScrollView(
      
      
      
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),
 
             FutureBuilder<DocumentSnapshot<Map<String, dynamic>>?>(
  future: () {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Future.value(null);
    }
    return FirebaseFirestore.instance
        .collection("users")
        .doc(currentUser.uid)
        .get();
  }(),
  builder: (context, snapshot) {
    if (!snapshot.hasData || snapshot.data == null) {
      return const Text(
        "Loading...",
        style: TextStyle(
          color: Colors.white,
          fontSize: 34,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    final data = snapshot.data!.data();
    if (data == null) {
      return const Text(
        "User not found",
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
        ),
      );
    }

    return Text(
      "Hello ${data["name"]} 👋",
      style: const TextStyle(
        color: Colors.white,
        fontSize: 34,
        fontWeight: FontWeight.bold,
      ),
    );
  },
),
              const SizedBox(height: 10),

              const Text(
                "Ready for a new adventure?",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              //////////////////////////////////////////////////////
              /// BANNER
              //////////////////////////////////////////////////////

              Container(
                height: 220,
                width: double.infinity,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),

                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://images.unsplash.com/photo-1507035895480-2b3156c31fc8",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                child: Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.4),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Keep Cycling",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Stay Healthy 🚴",
                        style: TextStyle(
                          color: Colors.greenAccent.shade400,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 35),

              //////////////////////////////////////////////////////
              /// SUMMARY TITLE
              //////////////////////////////////////////////////////

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [

                  const Text(
                    "Today's Summary",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RideHistoryScreen(),
      ),
    );
  },
  child: Text(
    "View All",
    style: TextStyle(
      color: Colors.greenAccent.shade400,
      fontSize: 18,
    ),
  ),
),
                ],
              ),

              const SizedBox(height: 25),

              //////////////////////////////////////////////////////
              /// FIRST ROW
              //////////////////////////////////////////////////////

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [

                  buildCard(
                    Icons.route,
                    "Distance",
                    "${distance.toStringAsFixed(2)} KM",
                    Colors.green,
                  ),


                  buildCard(
                    Icons.local_fire_department,
                    "Calories",
                    "${calories.toStringAsFixed(0)} Kcal",
                    Colors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              //////////////////////////////////////////////////////
              /// SECOND ROW
              //////////////////////////////////////////////////////

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [

                GestureDetector(

         onTap: () {

                        Navigator.push(
                        context,
                           MaterialPageRoute(
                                  builder: (context) => const SpeedScreen(),
                      ),
                         );
                         },

                        child: buildCard(
                          Icons.speed,
                          "Speed",
                          "${averageSpeed.toStringAsFixed(2)} KM/H",
                          Colors.blue,
                        ),
                      ),

                  buildCard(
                    Icons.timer,
                    "Ride Time",
                    "${duration ~/ 60} min ${duration % 60} sec",
                    Colors.purple,
                  ),
                ],
              ),

              const SizedBox(height: 40),

              //////////////////////////////////////////////////////
              /// START BUTTON
              //////////////////////////////////////////////////////

              Container(
                height: 80,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: const Color(0xFFB6FF3B),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SpeedScreen(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: [

                      const Icon(
                        Icons.pedal_bike,
                        color: Colors.black,
                        size: 40,
                      ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: const [

                          Text(
                            "Start New Ride",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Let's track your ride",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),

                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.black,

                        child: Icon(
                          Icons.arrow_forward,
                          color: Color(0xFFB6FF3B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      
      );
  },
      ),

      /////////////////////////////////////////////////////
      /// BOTTOM NAVIGATION BAR
      //////////////////////////////////////////////////////

      bottomNavigationBar: BottomNavigationBar(

  backgroundColor: const Color(0xFF081120),

  selectedItemColor: const Color(0xFFB6FF3B),
  unselectedItemColor: Colors.grey,

  type: BottomNavigationBarType.fixed,

  currentIndex: 0,

  onTap: (index) {

    // HOME
    if (index == 0) {

    }

    // SPEED
    else if (index == 2) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SpeedScreen(),
        ),
      );
    }

    // STATS
    else if (index == 3) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const StatsScreen(),
        ),
      );


    }


    // PROFILE
    else if (index == 4) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        ),
      );

    }

    else if (index == 1) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RideHistoryScreen(),
        ),
      );

    }
  },

  items: const [

    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: "Home",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.history),
      label: "Ride History",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.speed),
      label: "Speed",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.bar_chart),
      label: "Stats",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: "Profile",
    ),
  ],
),
    );
  }

  //////////////////////////////////////////////////////
  /// CARD WIDGET
  //////////////////////////////////////////////////////

  Widget buildCard(
    IconData icon,
    String title,
    String value,
    Color iconColor,
  ) {

    return Container(
      height: 150,
      width: 170,

      decoration: BoxDecoration(
        color: const Color(0xFF111C2E),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            color: iconColor,
            size: 40,
          ),

          const SizedBox(height: 15),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}