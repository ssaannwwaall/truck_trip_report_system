import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/trip_model.dart';
import '../../../data/repositories/trip_repository.dart';
import '../../../data/services/auth_service.dart';

class AddTripController extends GetxController {
  final TripRepository _tripRepository = Get.find();
  final AuthService _authService = Get.find();

  final formKey = GlobalKey<FormState>();
  final loadNumberController = TextEditingController();
  final brokerNameController = TextEditingController();
  final pickupController = TextEditingController();
  final dropoffController = TextEditingController();
  final totalRateController = TextEditingController();
  final fuelExpenseController = TextEditingController();
  final otherExpensesController = TextEditingController();

  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxBool isLoading = false.obs;
  final Rx<TripModel?> editingTrip = Rx<TripModel?>(null);

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      editingTrip.value = Get.arguments as TripModel;
      _populateFields();
    }
  }

  void _populateFields() {
    final trip = editingTrip.value!;
    loadNumberController.text = trip.loadNumber;
    brokerNameController.text = trip.brokerName;
    pickupController.text = trip.pickup;
    dropoffController.text = trip.dropoff;
    totalRateController.text = trip.totalRate.toString();
    fuelExpenseController.text = trip.fuelExpense.toString();
    otherExpensesController.text = trip.otherExpenses.toString();
    selectedDate.value = trip.date;
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  Future<void> saveTrip() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final trip = TripModel(
        id: editingTrip.value?.id,
        userId: _authService.userId!,
        loadNumber: loadNumberController.text,
        brokerName: brokerNameController.text,
        pickup: pickupController.text,
        dropoff: dropoffController.text,
        totalRate: double.parse(totalRateController.text),
        fuelExpense: double.parse(fuelExpenseController.text),
        otherExpenses: double.parse(otherExpensesController.text),
        date: selectedDate.value,
        createdAt: editingTrip.value?.createdAt ?? DateTime.now(),
        isCompleted: editingTrip.value?.isCompleted ?? false,
      );

      if (editingTrip.value != null) {
        await _tripRepository.updateTrip(trip);
        Get.back();
        Get.snackbar('Success', 'Trip updated successfully');
      } else {
        await _tripRepository.addTrip(trip);
        Get.back();
        Get.snackbar('Success', 'Trip added successfully');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to save trip: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    loadNumberController.dispose();
    brokerNameController.dispose();
    pickupController.dispose();
    dropoffController.dispose();
    totalRateController.dispose();
    fuelExpenseController.dispose();
    otherExpensesController.dispose();
    super.onClose();
  }
}
