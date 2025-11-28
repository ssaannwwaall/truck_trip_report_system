import 'package:get/get.dart';
import '../../../data/models/trip_model.dart';
import '../../../data/repositories/trip_repository.dart';

class CompletedTripsController extends GetxController {
  final TripRepository _tripRepository = Get.find();

  final RxList<TripModel> completedTrips = <TripModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCompletedTrips();
  }

  Future<void> loadCompletedTrips() async {
    try {
      isLoading.value = true;
      final allTrips = await _tripRepository.getAllTrips();
      completedTrips.value = allTrips
          .where((trip) => trip.isCompleted)
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      Get.snackbar('Error', 'Failed to load completed trips: $e');
    } finally {
      isLoading.value = false;
    }
  }
}