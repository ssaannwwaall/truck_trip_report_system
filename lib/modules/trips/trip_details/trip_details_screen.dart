import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/utils/date_helper.dart';
import '../../../core/routes/app_routes.dart';
import 'trip_details_controller.dart';

class TripDetailsScreen extends GetView<TripDetailsController> {
  const TripDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Get.toNamed(
                AppRoutes.ADD_TRIP,
                arguments: controller.trip,
              );
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInfoCard(),
              const SizedBox(height: 16),
              _buildBreakdownCard(),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Generate PDF Report',
                onPressed: controller.generatePDF,
                //icon: const Icon(Icons.picture_as_pdf),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoCard() {
    final trip = controller.trip;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trip Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _buildInfoRow('Load Number', trip.loadNumber),
            _buildInfoRow('Broker', trip.brokerName),
            _buildInfoRow('Date', DateHelper.formatDate(trip.date)),
            const SizedBox(height: 12),
            _buildInfoRow('Pickup', trip.pickup),
            _buildInfoRow('Dropoff', trip.dropoff),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownCard() {
    final trip = controller.trip;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Financial Breakdown',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _buildAmountRow(
              'Total Rate',
              trip.totalRate,
              Colors.blue,
              bold: true,
            ),
            const SizedBox(height: 8),
            const Text(
              'Expenses',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            _buildAmountRow('Fuel', trip.fuelExpense, Colors.red),
            _buildAmountRow('Other', trip.otherExpenses, Colors.red),
            _buildAmountRow(
              'Driver Pay (${controller.userProfile.value?.driverSalaryPercent ?? 0}%)',
              controller.driverPay,
              Colors.red,
            ),
            _buildAmountRow(
              'Factoring (${controller.userProfile.value?.factoringPercent ?? 0}%)',
              controller.factoringFee,
              Colors.red,
            ),
            const Divider(height: 24),
            _buildAmountRow(
              'Net Profit',
              controller.netProfit,
              Colors.green,
              bold: true,
              large: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow(
      String label,
      double amount,
      Color color, {
        bool bold = false,
        bool large = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: large ? 16 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            DateHelper.formatCurrency(amount),
            style: TextStyle(
              fontSize: large ? 18 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
