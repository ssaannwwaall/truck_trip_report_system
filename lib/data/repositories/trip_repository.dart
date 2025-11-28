import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/trip_model.dart';

class TripRepository {
  final AuthService _authService = Get.find();
  final FirestoreService _firestoreService = Get.find();

  Future<List<TripModel>> getAllTrips() async {
    final userId = _authService.userId;
    if (userId == null) return [];

    final snapshot = await _firestoreService.getUserTrips(userId);

    return snapshot.docs
        .map((doc) => TripModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<void> addTrip(TripModel trip) async {
    await _firestoreService.addTrip(trip.toMap());
  }

  Future<void> updateTrip(TripModel trip) async {
    if (trip.id != null) {
      await _firestoreService.updateTrip(trip.id!, trip.toMap());
    }
  }

  Future<void> deleteTrip(String tripId) async {
    await _firestoreService.deleteTrip(tripId);
  }

  Stream<List<TripModel>> getTripsStream() {
    final userId = _authService.userId;
    if (userId == null) return Stream.value([]);

    return _firestoreService.getUserTripsStream(userId).map(
          (snapshot) => snapshot.docs
          .map((doc) => TripModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList(),
    );
  }
}