import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class FirestoreService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get users => _db.collection('users');
  CollectionReference get trips => _db.collection('trips');

  // User Profile
  Future<void> saveUserProfile(String userId, Map<String, dynamic> data) async {
    await users.doc(userId).set(data, SetOptions(merge: true));
  }

  Future<DocumentSnapshot> getUserProfile(String userId) async {
    return await users.doc(userId).get();
  }

  // Trips
  Future<DocumentReference> addTrip(Map<String, dynamic> data) async {
    return await trips.add(data);
  }

  Future<void> updateTrip(String tripId, Map<String, dynamic> data) async {
    await trips.doc(tripId).update(data);
  }

  Future<void> deleteTrip(String tripId) async {
    await trips.doc(tripId).delete();
  }

  Future<QuerySnapshot> getUserTrips(String userId) async {
    return await trips
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .get();
  }

  Stream<QuerySnapshot> getUserTripsStream(String userId) {
    return trips
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots();
  }
}
