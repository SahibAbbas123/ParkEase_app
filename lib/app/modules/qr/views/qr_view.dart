import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../controllers/qr_controller.dart';

class QrView extends GetView<QrController> {
  const QrView({super.key});

  @override
  Widget build(BuildContext context) {
    final code = controller.bookingId;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('QR Simulation'),
          bottom: const TabBar(tabs: [
            Tab(text: 'My QR'),
            Tab(text: 'Scan'),
          ]),
        ),
        body: TabBarView(
          children: [
            // ========== My QR ==========
            Center(
              child: Obx(() => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (code.isEmpty) const Text('No booking code'), 
                  if (code.isNotEmpty)
                    QrImageView(
                      data: code.value,
                      version: QrVersions.auto,
                      size: 220,
                    ),
                  const SizedBox(height: 16),
                  Text('Status: ${controller.status.value}'),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: controller.markEntered,
                        child: const Text('Simulate Entry'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: controller.markExited,
                        child: const Text('Simulate Exit'),
                      ),
                    ],
                  ),
                ],
              )),
            ),

            // ========== Scan ==========
            Stack(
              children: [
                MobileScanner(
                  onDetect: (capture) {
                    final barcodes = capture.barcodes;
                    if (barcodes.isNotEmpty) {
                      final raw = barcodes.first.rawValue ?? '';
                      if (raw.isNotEmpty) {
                        Get.snackbar('Scanned', raw);
                      }
                    }
                  },
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.all(8),
                    child: const Text(
                      'Point camera at the booking QR to simulate gate scan',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}