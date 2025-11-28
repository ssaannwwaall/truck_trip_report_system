import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/date_helper.dart';
import '../../../core/routes/app_routes.dart';
import 'completed_trips_controller.dart';

class CompletedTripsScreen extends GetView<CompletedTripsController> {
  const CompletedTripsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Completed Trips'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.completedTrips.isEmpty) {
          return const Center(
            child: Text('No completed trips'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.completedTrips.length,
          itemBuilder: (context, index) {
            final trip = controller.completedTrips[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text('Load #${trip.loadNumber}'),
                subtitle: Text(
                  '${trip.pickup} → ${trip.dropoff}\n${DateHelper.formatDate(trip.date)}',
                ),
                trailing: Text(
                  DateHelper.formatCurrency(trip.totalRate),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                onTap: () {
                  Get.toNamed(
                    AppRoutes.TRIP_DETAILS,
                    arguments: trip,
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}