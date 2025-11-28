import 'package:get/get.dart';
import '../../data/models/trip_model.dart';
import '../../data/models/user_profile_model.dart';
import '../../data/repositories/trip_repository.dart';
import '../../data/repositories/profile_repository.dart';

class HomeController extends GetxController {
  final TripRepository _tripRepository = Get.find();
  final ProfileRepository _profileRepository = Get.find();

  final RxList<TripModel> allTrips = <TripModel>[].obs;
  final RxList<TripModel> filteredTrips = <TripModel>[].obs;
  final Rx<UserProfile?> userProfile = Rx<UserProfile?>(null);
  final RxBool isLoading = false.obs;

  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);
  final RxInt selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;

      userProfile.value = await _profileRepository.getUserProfile();
      allTrips.value = await _tripRepository.getAllTrips();

      applyFilter();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilter() {
    var result = allTrips.where((trip) => !trip.isCompleted).toList();

    if (startDate.value != null && endDate.value != null) {
      result = result.where((trip) {
        return trip.date.isAfter(startDate.value!.subtract(const Duration(days: 1))) &&
            trip.date.isBefore(endDate.value!.add(const Duration(days: 1)));
      }).toList();
    }

    result.sort((a, b) => b.date.compareTo(a.date));
    filteredTrips.value = result;
  }

  void setDateRange(DateTime start, DateTime end) {
    startDate.value = start;
    endDate.value = end;
    applyFilter();
  }

  void clearDateFilter() {
    startDate.value = null;
    endDate.value = null;
    applyFilter();
  }

  Future<void> markAsCompleted(TripModel trip) async {
    try {
      await _tripRepository.updateTrip(
          trip.copyWith(isCompleted: true)
      );
      await loadData();
      Get.snackbar('Success', 'Trip marked as completed');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update trip: $e');
    }
  }

  Future<void> deleteTrip(String tripId) async {
    try {
      await _tripRepository.deleteTrip(tripId);
      await loadData();
      Get.snackbar('Success', 'Trip deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete trip: $e');
    }
  }

  // Calculations
  double calculateDriverPay(TripModel trip) {
    if (userProfile.value == null) return 0;
    return trip.totalRate * (userProfile.value!.driverSalaryPercent / 100);
  }

  double calculateFactoring(TripModel trip) {
    if (userProfile.value == null) return 0;
    return trip.totalRate * (userProfile.value!.factoringPercent / 100);
  }

  double calculateNetProfit(TripModel trip) {
    final driverPay = calculateDriverPay(trip);
    final factoring = calculateFactoring(trip);
    return trip.totalRate - trip.totalExpenses - driverPay - factoring;
  }

  double get totalRevenue {
    return filteredTrips.fold(0, (sum, trip) => sum + trip.totalRate);
  }

  double get totalExpenses {
    return filteredTrips.fold(0, (sum, trip) => sum + trip.totalExpenses);
  }

  double get totalProfit {
    return filteredTrips.fold(0, (sum, trip) => sum + calculateNetProfit(trip));
  }
}