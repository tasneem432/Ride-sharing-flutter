import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/area_controller.dart';
import '../models/area_model.dart';

class AreaListItem extends StatelessWidget {
  final AreaModel area;
  final AreaController controller;

  const AreaListItem({
    Key? key,
    required this.area,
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
                area.areaName,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                _showAddEditDialog(context, area: area);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete Area",
                  middleText: "Are you sure you want to delete '${area.areaName}'?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  onConfirm: () {
                    Get.back();
                    controller.deleteArea(area.id);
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
  void _showAddEditDialog(BuildContext context, {AreaModel? area}) {
    final textController = TextEditingController(text: area?.areaName ?? '');
    final isEditing = area != null;

    Get.defaultDialog(
      title: isEditing ? "Edit Area" : "Add New Area",
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: textController,
          decoration: const InputDecoration(labelText: "Area Name"),
          autofocus: true,
        ),
      ),
      textConfirm: "Save",
      textCancel: "Cancel",
      onConfirm: () {
        final name = textController.text.trim();
        if (name.isNotEmpty) {
          if (isEditing) {
            controller.updateArea(area.id, name);
          } else {
            // This is handled by the main screen's button
          }
          Get.back();
        } else {
          Get.snackbar("Invalid Input", "Name cannot be empty.");
        }
      },
    );
  }
}