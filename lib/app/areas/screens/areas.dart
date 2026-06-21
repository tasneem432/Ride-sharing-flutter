import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/area_controller.dart';
import '../models/area_model.dart';
import '../widgets/area_list_item.dart';

class Areas extends StatelessWidget {
  static const pageRoute = "/areas-screen";
  const Areas({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final AreaController controller = Get.put(AreaController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Areas"),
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
                _showAddEditDialog(context, controller);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
              ),
            ),
            const SizedBox(height: 16),

            // The list of areas
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else if (controller.areaList.isEmpty) {
                  return const Center(child: Text("No areas found."));
                } else {
                  return ListView.builder(
                    itemCount: controller.areaList.length,
                    itemBuilder: (context, index) {
                      final area = controller.areaList[index];
                      return AreaListItem(
                        area: area,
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

  // Reusable dialog for adding and editing
  void _showAddEditDialog(BuildContext context, AreaController controller, {AreaModel? area}) {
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
            controller.updateArea(area!.id, name);
          } else {
            controller.addArea(name);
          }
          Get.back();
        } else {
          Get.snackbar("Invalid Input", "Name cannot be empty.");
        }
      },
    );
  }
}