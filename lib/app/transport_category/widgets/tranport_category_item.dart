import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ride_sharing/app/transport_category/models/transportCategoriesModel.dart';
import '../controllers/transport_category_controller.dart';

class TransportListItem extends StatelessWidget {
  final TransportCategoryModel category;
  final TransportCategoryController controller;

  const TransportListItem({
    Key? key,
    required this.category,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                category.transportName,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                _showAddEditDialog(context, category: category);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete Category",
                  middleText:
                      "Are you sure you want to delete '${category.transportName}'?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  onConfirm: () {
                    Get.back(); // Close the dialog first
                    controller.deleteCategory(category.id);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Reusable dialog for both adding and editing
  void _showAddEditDialog(BuildContext context, {TransportCategoryModel? category}) {
    final textController =
        TextEditingController(text: category?.transportName ?? '');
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