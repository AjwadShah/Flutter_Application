import 'package:flutter/material.dart';
import 'map_screen.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'ride_summary_screen.dart';

import '../services/firestore_service.dart';

class SpeedScreen extends StatefulWidget {
  const SpeedScreen({super.key});

  @override
  State<SpeedScreen> createState() => _SpeedScreenState();
}

class _SpeedScreenState extends State<SpeedScreen> {
final FirestoreService firestoreService = FirestoreService();
       bool isRideStarted = false;

double currentSpeed = 0;
double totalDistance = 0;
double maxSpeed = 0;
double averageSpeed = 0;


int seconds = 0;

Timer? timer;DateTime? previousTime;
StreamSubscription<Position>? positionStream;

Position? previousPosition;
double calculateCalories() {

  return totalDistance * 35;

}
void startTimer() {
  timer = Timer.periodic(
    const Duration(seconds: 1),
    (timer) {
      setState(() {
        seconds++;
      });
    },
  );
}

void stopTimer() {
  timer?.cancel();
}
Future<bool> requestPermission() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

  if (!serviceEnabled) {
    return false;
  }

  LocationPermission permission =
      await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  if (permission == LocationPermission.deniedForever) {
    return false;
  }

  return true;
}
Future<void> startRide() async {
  bool granted = await requestPermission();

  if (!granted) return;

  startTimer();

  isRideStarted = true;

  positionStream =
      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best,
          distanceFilter: 5,
        ),
      ).listen((Position position) {
        print("GPS Speed = ${position.speed}");
        setState(() {
          if (previousPosition != null && previousTime != null) {

  double distance = Geolocator.distanceBetween(
    previousPosition!.latitude,
    previousPosition!.longitude,
    position.latitude,
    position.longitude,
  );

  int timePassed =
      DateTime.now().difference(previousTime!).inSeconds;

  if (timePassed > 0) {
    currentSpeed = (distance / timePassed) * 3.6;
  }
}

          if (currentSpeed > maxSpeed) {
            maxSpeed = currentSpeed;
          }

          if (seconds > 0) {
            averageSpeed =
                totalDistance /
                (seconds / 3600);
          }

          if (previousPosition != null) {
            totalDistance +=
                Geolocator.distanceBetween(
                      previousPosition!.latitude,
                      previousPosition!.longitude,
                      position.latitude,
                      position.longitude,
                    ) /
                1000;
          }

          previousPosition = position;
          
previousTime = DateTime.now();
        });
      });
}

  Future<void> stopRide() async {

  timer?.cancel();

  positionStream?.cancel();

  double calories = calculateCalories();

  await firestoreService.saveRide(
    distance: totalDistance,
    duration: seconds,
    averageSpeed: averageSpeed,
    maxSpeed: maxSpeed,
    calories: calories,
  );

  Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => RideSummaryScreen(
      distance: totalDistance,
      duration: seconds,
      averageSpeed: averageSpeed,
      maxSpeed: maxSpeed,
      calories: calculateCalories(),
    ),
  ),
);

  setState(() {
    isRideStarted = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Ride Saved Successfully"),
    ),
  );
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      

      //////////////////////////////////////////////////////
      /// APP BAR
      //////////////////////////////////////////////////////

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 150, 4, 255),
        elevation: 0,
        title: const Text(
          "Live Speed",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      //////////////////////////////////////////////////////
      /// BODY
      //////////////////////////////////////////////////////

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              //////////////////////////////////////////////////////
              /// TITLE
              //////////////////////////////////////////////////////

              const Text(
                "Current Speed",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              //////////////////////////////////////////////////////
              /// CIRCULAR SPEED METER
              //////////////////////////////////////////////////////

              Stack(
                alignment: Alignment.center,
                children: [
                  // OUTER CIRCLE
                  SizedBox(
                    height: 280,
                    width: 280,
                    child: CircularProgressIndicator(
                      value: 0.7,
                      strokeWidth: 15,
                      backgroundColor: Colors.white12,
                      valueColor: const AlwaysStoppedAnimation(
                        Color.fromARGB(255, 255, 59, 59),
                      ),
                    ),
                  ),

                  //////////////////////////////////////////////////////
                  /// INNER CONTENT
                  //////////////////////////////////////////////////////

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.speed,
                        color: Color(0xFFB6FF3B),
                        size: 50,
                      ),
                      const SizedBox(height: 20),
                      Text(
  currentSpeed.toStringAsFixed(1),
  style: const TextStyle(
    color: Colors.white,
    fontSize: 70,
    fontWeight: FontWeight.bold,
  ),
),
                      const Text(
                        "KM/H",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 22,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 50),
              SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor:
          isRideStarted ? Colors.red : const Color(0xFFB6FF3B),
    ),
  onPressed: () async {
  if (!isRideStarted) {
    await startRide();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MapScreen(),
      ),
    );
  } else {
    stopRide();
  }
},
    child: Text(
      isRideStarted ? "STOP RIDE" : "START RIDE",
      style: const TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
                    SizedBox(height: 30),
            
              //////////////////////////////////////////////////////
              /// INFO CARDS ROW 1
              //////////////////////////////////////////////////////

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildInfoCard(
                    Icons.route,
                    "Distance",
                    "${totalDistance.toStringAsFixed(1)} KM",
                  ),
                  buildInfoCard(
                    Icons.timer,
                    "Time",
                    "${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}",
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildInfoCard(
                    Icons.bolt,
                    "Max Speed",
                    "${maxSpeed.toStringAsFixed(1)} KM/H",
                  ),
                  buildInfoCard(
                    Icons.speed,
                    "Avg Speed",
                    "${averageSpeed.toStringAsFixed(1)} KM/H",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoCard(IconData icon, String title, String value) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111B2C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: const Color.fromARGB(255, 150, 4, 255),
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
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
    );


    
  }
}
        