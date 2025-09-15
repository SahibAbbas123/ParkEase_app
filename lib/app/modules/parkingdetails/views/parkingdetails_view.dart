import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parking/app/routes/app_pages.dart';
import '../controllers/parkingdetails_controller.dart';

class ParkingdetailsView extends GetView<ParkingdetailsController> {
  const ParkingdetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Extract the 'name' field from the args map
        title: Text(
          controller.args['name'] ?? "parking details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'ParkingdetailsView is working for ${controller.args["name"] ?? ""}',
          style: const TextStyle(fontSize: 20),
        ),
      ),
      // ⬇️ Add this inside build(...) before the closing Scaffold parenthesis:
bottomNavigationBar: Padding(
  padding: const EdgeInsets.all(16),
  child: SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: () {
        final lotId = controller.args['lotId'] ?? '';   // you pass this from the list/map
        Get.toNamed(
          Routes.BOOKING,
          arguments: {
            'lotId': lotId,
            // 'spotId': preselect if you have it here; otherwise choose in BookingView
          },
        );
      },
      child: const Text('Book this spot'),
    ),
  ),
),
    );
  }
}
