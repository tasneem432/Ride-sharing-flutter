import 'package:get/get.dart';
import 'package:ride_sharing/app/transport_category/models/transportCategoriesModel.dart';
import '../services/transport_category_service.dart';

class TransportCategoryController extends GetxController {
  // Observable list to hold the transport categories. The UI will react to changes here.
  var transportList = <TransportCategoryModel>[].obs;
  // Observable boolean to track loading state
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchTransportCategories(); // Fetch data when the controller is initialized
    super.onInit();
  }

  // Fetch all categories from the service
  void fetchTransportCategories() async {
    try {
      isLoading(true);
      var categories = await TransportCategoryService.getCategories();
      transportList.assignAll(categories);
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load data: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  // Add a new category
  void addCategory(String name) async {
    try {
      await TransportCategoryService.addCategory(name);
      Get.snackbar("Success", "Category added successfully");
      fetchTransportCategories(); // Refresh the list
    } catch (e) {
      Get.snackbar("Error", "Failed to add category: ${e.toString()}");
    }
  }

  // Update an existing category
  void updateCategory(int id, String name) async {
    try {
      await TransportCategoryService.updateCategory(id, name);
      Get.snackbar("Success", "Category updated successfully");
      fetchTransportCategories(); // Refresh the list
    } catch (e) {
      Get.snackbar("Error", "Failed to update category: ${e.toString()}");
    }
  }

  // Delete a category
  void deleteCategory(int id) async {
    try {
      await TransportCategoryService.deleteCategory(id);
      // For better UX, remove the item from the list immediately
      transportList.removeWhere((item) => item.id == id);
      Get.snackbar("Success", "Category deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete category: ${e.toString()}");
      // Optional: if deletion fails, you might want to refresh the list to restore the item
      // fetchTransportCategories();
    }
  }
}