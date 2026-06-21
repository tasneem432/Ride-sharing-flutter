import 'package:get/get.dart';
import 'package:ride_sharing/app/areas/services/area_services.dart';
import '../models/area_model.dart';

class AreaController extends GetxController {
  var areaList = <AreaModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchAreas();
    super.onInit();
  }

  void fetchAreas() async {
    try {
      isLoading(true);
      var areas = await AreaService.getAreas();
      areaList.assignAll(areas);
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load areas: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  void addArea(String name) async {
    try {
      await AreaService.addArea(name);
      Get.snackbar("Success", "Area added successfully");
      fetchAreas(); // Refresh the list
    } catch (e) {
      Get.snackbar("Error", "Failed to add area: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void updateArea(int id, String name) async {
    try {
      await AreaService.updateArea(id, name);
      Get.snackbar("Success", "Area updated successfully");
      fetchAreas(); // Refresh the list
    } catch (e) {
      Get.snackbar("Error", "Failed to update area: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void deleteArea(int id) async {
    try {
      await AreaService.deleteArea(id);
      areaList.removeWhere((item) => item.id == id); // Optimistic UI update
      Get.snackbar("Success", "Area deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete area: ${e.toString()}", snackPosition: SnackPosition.BOTTOM);
    }
  }
}