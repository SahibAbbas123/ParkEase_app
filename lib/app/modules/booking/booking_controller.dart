import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingController extends GetxController {
  final isLoading = false.obs;
  final lotId = ''.obs;
  final spotId = ''.obs;
  final startTime = Rxn<DateTime>();
  final endTime = Rxn<DateTime>();
  final bookingId = ''.obs; // Firestore doc id

  final _db = FirebaseFirestore.instance;

  Future<void> createBooking({
    required String lotId,
    required String spotId,
    required DateTime start,
    required DateTime end,
  }) async {
    isLoading.value = true;
    try {
      final ref = await _db.collection('bookings').add({
        'lotId': lotId,
        'spotId': spotId,
        'start': start.toUtc(),
        'end': end.toUtc(),
        'status': 'reserved',
        'createdAt': FieldValue.serverTimestamp(),
      });
      bookingId.value = ref.id;
      Get.snackbar('Success', 'Booking created: ${ref.id}');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}