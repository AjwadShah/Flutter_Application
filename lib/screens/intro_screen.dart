import 'package:flutter/material.dart';
import 'login_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF081120),

      body: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Container(
              height: 300,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),

                image: const DecorationImage(
                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1517649763962-0c623066013b",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Track Your Cycling Journey",
              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Monitor your rides, check your speed, "
                  "track your distance and stay fit with CycleTrack.",
              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey,
                fontSize: 18,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 50),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB6FF3B),

                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 15,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },

              child: const Row(
                mainAxisSize: MainAxisSize.min,

                children: [

                  Text(
                    "Get Started",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(width: 10),

                  Icon(
                    Icons.arrow_forward,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}