import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/utils/validators.dart';
import '../../../core/utils/date_helper.dart';
import 'add_trip_controller.dart';

class AddTripScreen extends GetView<AddTripController> {
  const AddTripScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
          controller.editingTrip.value != null ? 'Edit Trip' : 'Add Trip',
        )),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField(
                  label: 'Load Number',
                  controller: controller.loadNumberController,
                  validator: (v) => Validators.required(v, 'Load number'),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Broker Name',
                  controller: controller.brokerNameController,
                  validator: (v) => Validators.required(v, 'Broker name'),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Pickup Location',
                  controller: controller.pickupController,
                  validator: (v) => Validators.required(v, 'Pickup location'),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Dropoff Location',
                  controller: controller.dropoffController,
                  validator: (v) => Validators.required(v, 'Dropoff location'),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Total Rate (\$)',
                  controller: controller.totalRateController,
                  keyboardType: TextInputType.number,
                  validator: (v) => Validators.number(v, 'Total rate'),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Fuel Expense (\$)',
                  controller: controller.fuelExpenseController,
                  keyboardType: TextInputType.number,
                  validator: (v) => Validators.number(v, 'Fuel expense'),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Other Expenses (\$)',
                  controller: controller.otherExpensesController,
                  keyboardType: TextInputType.number,
                  validator: (v) => Validators.number(v, 'Other expenses'),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                ),
                const SizedBox(height: 16),
                Obx(() => CustomTextField(
                  label: 'Date',
                  controller: TextEditingController(
                    text: DateHelper.formatDate(controller.selectedDate.value),
                  ),
                  readOnly: true,
                  onTap: () => controller.selectDate(context),
                  suffixIcon: const Icon(Icons.calendar_today),
                )),
                const SizedBox(height: 32),
                Obx(() => CustomButton(
                  text: controller.editingTrip.value != null ? 'Update Trip' : 'Add Trip',
                  onPressed: controller.saveTrip,
                  isLoading: controller.isLoading.value,
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}