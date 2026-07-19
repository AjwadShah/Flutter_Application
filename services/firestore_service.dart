import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // Save User Profile
  Future<void> saveUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await firestore.collection("users").doc(uid).set({
      "uid": uid,
      "name": name,
      "email": email,
      "createdAt": Timestamp.now(),
    });
  }

  // Save Ride
  Future<void> saveRide({
    required double distance,
    required int duration,
    required double averageSpeed,
    required double maxSpeed,
    required double calories,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("rides")
        .add({
      "distance": distance,
      "duration": duration,
      "averageSpeed": averageSpeed,
      "maxSpeed": maxSpeed,
      "calories": calories,
      "date": Timestamp.now(),
    });
  }
}