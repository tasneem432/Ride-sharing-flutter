import 'package:get/get.dart';
import 'package:ride_sharing/app/remaining_seat/services/remaining_seat_services.dart';
import '../models/remaining_seat_model.dart';

class RemainingSeatController extends GetxController {
  var seatList = <RemainingSeatModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchRemainingSeats();
    super.onInit();
  }

  void fetchRemainingSeats() async {
    try {
      isLoading(true);
      var seats = await RemainingSeatService.getRemainingSeats();
      seatList.assignAll(seats);
    } catch (e) {
      Get.snackbar("Error", "Failed to load data: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  void addRemainingSeat(int seats) async {
    try {
      await RemainingSeatService.addRemainingSeat(seats);
      Get.snackbar("Success", "Entry added successfully");
      fetchRemainingSeats();
    } catch (e) {
      Get.snackbar("Error", "Failed to add entry: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void updateRemainingSeat(int id, int seats) async {
    try {
      await RemainingSeatService.updateRemainingSeat(id, seats);
      Get.snackbar("Success", "Entry updated successfully");
      fetchRemainingSeats();
    } catch (e) {
      Get.snackbar("Error", "Failed to update entry: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void deleteRemainingSeat(int id) async {
    try {
      await RemainingSeatService.deleteRemainingSeat(id);
      seatList.removeWhere((item) => item.id == id);
      Get.snackbar("Success", "Entry deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete entry: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }
}