import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parking/app/modules/booking/booking_controller.dart';
import 'package:parking/app/routes/app_pages.dart';

class BookingView extends GetView<BookingController> {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    final lotCtrl = TextEditingController();
    final spotCtrl = TextEditingController();
    DateTime? start;
    DateTime? end;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: lotCtrl, decoration: const InputDecoration(labelText: 'Lot ID')),
            const SizedBox(height: 8),
            TextField(controller: spotCtrl, decoration: const InputDecoration(labelText: 'Spot ID')),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 30)),
                        initialDate: DateTime.now(),
                      );
                      if (picked != null) start = picked;
                    },
                    child: const Text('Pick Start Date'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 30)),
                        initialDate: DateTime.now().add(const Duration(days: 1)),
                      );
                      if (picked != null) end = picked;
                    },
                    child: const Text('Pick End Date'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () async {
                          if (lotCtrl.text.isEmpty || spotCtrl.text.isEmpty || start == null || end == null) {
                            Get.snackbar('Missing', 'Fill all fields');
                            return;
                          }
                          await controller.createBooking(
                            lotId: lotCtrl.text.trim(),
                            spotId: spotCtrl.text.trim(),
                            start: start!,
                            end: end!,
                          );
                          if (controller.bookingId.isNotEmpty) {
                            Get.toNamed(Routes.QR, arguments: {
                              'bookingId': controller.bookingId.value,
                            });
                          }
                        },
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text('Confirm & Generate QR'),
                )),
          ],
        ),
      ),
    );
  }
}