import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/user_profile_model.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../core/routes/app_routes.dart';

class SettingsController extends GetxController {
  final ProfileRepository _profileRepository = Get.find();
  final AuthRepository _authRepository = Get.find();

  final driverSalaryController = TextEditingController();
  final ownerPercentController = TextEditingController();
  final brokerPercentController = TextEditingController();
  final factoringPercentController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final Rx<UserProfile?> userProfile = Rx<UserProfile?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      userProfile.value = await _profileRepository.getUserProfile();

      if (userProfile.value != null) {
        driverSalaryController.text = userProfile.value!.driverSalaryPercent.toString();
        ownerPercentController.text = userProfile.value!.ownerPercent.toString();
        brokerPercentController.text = userProfile.value!.brokerPercent.toString();
        factoringPercentController.text = userProfile.value!.factoringPercent.toString();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final updatedProfile = userProfile.value!.copyWith(
        driverSalaryPercent: double.parse(driverSalaryController.text),
        ownerPercent: double.parse(ownerPercentController.text),
        brokerPercent: double.parse(brokerPercentController.text),
        factoringPercent: double.parse(factoringPercentController.text),
        updatedAt: DateTime.now(),
      );

      await _profileRepository.saveUserProfile(updatedProfile);
      userProfile.value = updatedProfile;

      Get.snackbar(
        'Success',
        'Profile updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save profile: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
      Get.offAllNamed(AppRoutes.LOGIN);
      Get.snackbar('Success', 'Logged out successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to logout: $e');
    }
  }

  Future<void> deleteAccount() async {
    Get.defaultDialog(
      title: 'Delete Account',
      middleText: 'Are you sure you want to delete your account? This action cannot be undone.',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        Get.back();
        try {
          isLoading.value = true;
          await _authRepository.deleteAccount();
          Get.offAllNamed(AppRoutes.LOGIN);
          Get.snackbar('Success', 'Account deleted successfully');
        } catch (e) {
          Get.snackbar('Error', 'Failed to delete account: $e');
        } finally {
          isLoading.value = false;
        }
      },
    );
  }

  @override
  void onClose() {
    driverSalaryController.dispose();
    ownerPercentController.dispose();
    brokerPercentController.dispose();
    factoringPercentController.dispose();
    super.onClose();
  }
}