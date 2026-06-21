import 'package:get/get.dart';
import 'package:ride_sharing/app/time_slot/services/time_slot_services.dart';
import '../models/time_slot_model.dart';

class TimeSlotController extends GetxController {
  var slotList = <TimeSlotModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchTimeSlots();
    super.onInit();
  }

  void fetchTimeSlots() async {
    try {
      isLoading(true);
      var slots = await TimeSlotService.getTimeSlots();
      slotList.assignAll(slots);
    } catch (e) {
      Get.snackbar("Error", "Failed to load data: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  void addTimeSlot(String slots) async {
    try {
      await TimeSlotService.addTimeSlot(slots);
      Get.snackbar("Success", "Time Slot added successfully");
      fetchTimeSlots();
    } catch (e) {
      Get.snackbar("Error", "Failed to add slot: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void updateTimeSlot(int id, String slots) async {
    try {
      await TimeSlotService.updateTimeSlot(id, slots);
      Get.snackbar("Success", "Time Slot updated successfully");
      fetchTimeSlots();
    } catch (e) {
      Get.snackbar("Error", "Failed to update slot: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void deleteTimeSlot(int id) async {
    try {
      await TimeSlotService.deleteTimeSlot(id);
      slotList.removeWhere((item) => item.id == id);
      Get.snackbar("Success", "Time Slot deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete slot: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }
}