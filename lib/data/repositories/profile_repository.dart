import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_profile_model.dart';

class ProfileRepository {
  final AuthService _authService = Get.find();
  final FirestoreService _firestoreService = Get.find();

  Future<UserProfile?> getUserProfile() async {
    final userId = _authService.userId;
    if (userId == null) return null;

    final doc = await _firestoreService.getUserProfile(userId);

    if (doc.exists) {
      return UserProfile.fromMap(doc.data() as Map<String, dynamic>);
    }

    // Create default profile if doesn't exist
    final profile = UserProfile(
      userId: userId,
      updatedAt: DateTime.now(),
    );

    await saveUserProfile(profile);
    return profile;
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _firestoreService.saveUserProfile(
      profile.userId,
      profile.toMap(),
    );
  }
}
