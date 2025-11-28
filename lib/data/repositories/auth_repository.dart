import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_profile_model.dart';

class AuthRepository {
  final AuthService _authService = Get.find();
  final FirestoreService _firestoreService = Get.find();

  Future<void> login(String email, String password) async {
    await _authService.signInWithEmail(email, password);
  }

  Future<void> signup(String email, String password) async {
    final userCredential = await _authService.signUpWithEmail(email, password);

    // Create default profile
    final profile = UserProfile(
      userId: userCredential.user!.uid,
      updatedAt: DateTime.now(),
    );

    await _firestoreService.saveUserProfile(
      userCredential.user!.uid,
      profile.toMap(),
    );
  }

  Future<void> resetPassword(String email) async {
    await _authService.sendPasswordResetEmail(email);
  }

  Future<void> logout() async {
    await _authService.signOut();
  }

  Future<void> deleteAccount() async {
    final userId = _authService.userId;
    if (userId != null) {
      // Delete user data from Firestore
      await _firestoreService.users.doc(userId).delete();

      // Delete all user trips
      final trips = await _firestoreService.trips
          .where('userId', isEqualTo: userId)
          .get();

      for (var doc in trips.docs) {
        await doc.reference.delete();
      }

      // Delete auth account
      await _authService.deleteAccount();
    }
  }

  String? get currentUserId => _authService.userId;
  bool get isLoggedIn => _authService.currentUser != null;
}
