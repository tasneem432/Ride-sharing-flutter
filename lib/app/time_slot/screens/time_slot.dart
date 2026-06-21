// import 'package:flutter/material.dart';

// class TimeSlot extends StatelessWidget {
//   static const pageRoute = "/time-slots";
//   const TimeSlot({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text("Time slots Screen"),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/time_slot_controller.dart';
import '../models/time_slot_model.dart';
import '../widgets/time_slot_list_item.dart';

class TimeSlot extends StatelessWidget {
  static const pageRoute = "/time-slots";
  const TimeSlot({super.key});

  @override
  Widget build(BuildContext context) {
    final TimeSlotController controller = Get.put(TimeSlotController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Time Slots"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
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
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else if (controller.slotList.isEmpty) {
                  return const Center(child: Text("No time slots found."));
                } else {
                  return ListView.builder(
                    itemCount: controller.slotList.length,
                    itemBuilder: (context, index) {
                      final slot = controller.slotList[index];
                      return TimeSlotListItem(
                        slot: slot,
                        controller: controller,
                        onEditPressed: () {
                          _showAddEditDialog(context, controller, slot: slot);
                        },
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
}

// Reusable dialog for both adding and editing
void _showAddEditDialog(BuildContext context, TimeSlotController controller, {TimeSlotModel? slot}) {
  final textController = TextEditingController(text: slot?.slots ?? '');
  final isEditing = slot != null;

  Get.defaultDialog(
    title: isEditing ? "Edit Time Slot" : "Add New Time Slot",
    content: Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: textController,
        decoration: const InputDecoration(labelText: "Time Slot (e.g., 9:00 AM - 10:00 AM)"),
        autofocus: true,
      ),
    ),
    textConfirm: "Save",
    textCancel: "Cancel",
    onConfirm: () {
      final newSlots = textController.text.trim();
      if (newSlots.isNotEmpty) {
        if (isEditing) {
          controller.updateTimeSlot(slot.id, newSlots);
        } else {
          controller.addTimeSlot(newSlots);
        }
        Get.back();
      } else {
        Get.snackbar("Invalid Input", "Time slot cannot be empty.");
      }
    },
  );
}