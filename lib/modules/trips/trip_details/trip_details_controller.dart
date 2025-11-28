import 'package:get/get.dart';
import '../../../data/models/trip_model.dart';
import '../../../data/models/user_profile_model.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/services/pdf_service.dart';

class TripDetailsController extends GetxController {
  final ProfileRepository _profileRepository = Get.find();
  final PDFService _pdfService = Get.find();

  late final TripModel trip;
  final Rx<UserProfile?> userProfile = Rx<UserProfile?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    trip = Get.arguments as TripModel;
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      userProfile.value = await _profileRepository.getUserProfile();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  double get driverPay {
    if (userProfile.value == null) return 0;
    return trip.totalRate * (userProfile.value!.driverSalaryPercent / 100);
  }

  double get factoringFee {
    if (userProfile.value == null) return 0;
    return trip.totalRate * (userProfile.value!.factoringPercent / 100);
  }

  double get netProfit {
    return trip.totalRate - trip.totalExpenses - driverPay - factoringFee;
  }

  Future<void> generatePDF() async {
    if (userProfile.value == null) return;

    try {
      isLoading.value = true;
      await _pdfService.generateTripPDF(trip, userProfile.value!);
      Get.snackbar('Success', 'PDF generated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to generate PDF: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
