import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class QrController extends GetxController {
  final bookingId = ''.obs;
  final status = 'reserved'.obs; // reserved -> entered -> exited

  final _db = FirebaseFirestore.instance;

  @override
  void onInit() {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    bookingId.value = (args['bookingId'] ?? '') as String;
    super.onInit();
  }

  Future<void> markEntered() async {
    if (bookingId.isEmpty) return;
    await _db.collection('bookings').doc(bookingId.value).update({
      'status': 'entered',
      'entryAt': FieldValue.serverTimestamp(),
    });
    status.value = 'entered';
  }

  Future<void> markExited() async {
    if (bookingId.isEmpty) return;
    await _db.collection('bookings').doc(bookingId.value).update({
      'status': 'exited',
      'exitAt': FieldValue.serverTimestamp(),
    });
    status.value = 'exited';
  }
}