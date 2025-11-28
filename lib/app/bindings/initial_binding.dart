import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/firestore_service.dart';
import '../../data/services/pdf_service.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/trip_repository.dart';
import '../../data/repositories/profile_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.put(AuthService(), permanent: true);
    Get.put(FirestoreService(), permanent: true);
    Get.put(PDFService(), permanent: true);

    // Repositories
    Get.put(AuthRepository(), permanent: true);
    Get.put(TripRepository(), permanent: true);
    Get.put(ProfileRepository(), permanent: true);
  }
}
