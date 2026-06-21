// import 'package:flutter/material.dart';

// class TransportsCategory extends StatelessWidget {
//   static const pageRoute = "/transportation-category";
//   const TransportsCategory({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Transport Category"),
//       ),
//       body: Center(
//         child: Text("Transportation Category Screen"),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ride_sharing/app/transport_category/models/transportCategoriesModel.dart';
import 'package:ride_sharing/app/transport_category/widgets/tranport_category_item.dart';
import '../controllers/transport_category_controller.dart';

class TransportsCategory extends StatelessWidget {
  static const pageRoute = "/transportation-category";
  const TransportsCategory({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller. GetX will create it only once.
    final TransportCategoryController controller =
        Get.put(TransportCategoryController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Transportation Category"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // "Add new" button
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add new"),
              onPressed: () {
                // Show the dialog for adding a new item
                _showAddEditDialog(context, controller);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
              ),
            ),
            const SizedBox(height: 16),

            // The list of categories
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else if (controller.transportList.isEmpty) {
                  return const Center(child: Text("No categories found."));
                } else {
                  return ListView.builder(
                    itemCount: controller.transportList.length,
                    itemBuilder: (context, index) {
                      final category = controller.transportList[index];
                      return TransportListItem(
                        category: category,
                        controller: controller,
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
  
  // Reusable dialog for adding
  void _showAddEditDialog(BuildContext context, TransportCategoryController controller, {TransportCategoryModel? category}) {
    final textController = TextEditingController(text: category?.transportName ?? '');
    final isEditing = category != null;

    Get.defaultDialog(
      title: isEditing ? "Edit Category" : "Add New Category",
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: textController,
          decoration: const InputDecoration(labelText: "Category Name"),
          autofocus: true,
        ),
      ),
      textConfirm: "Save",
      textCancel: "Cancel",
      onConfirm: () {
        final name = textController.text.trim();
        if (name.isNotEmpty) {
          if (isEditing) {
            controller.updateCategory(category.id, name);
          } else {
            controller.addCategory(name);
          }
          Get.back(); // Close dialog
        } else {
          Get.snackbar("Invalid Input", "Name cannot be empty.");
        }
      },
    );
  }
}