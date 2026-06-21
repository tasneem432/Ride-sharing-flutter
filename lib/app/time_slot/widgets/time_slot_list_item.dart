import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/time_slot_controller.dart';
import '../models/time_slot_model.dart';

class TimeSlotListItem extends StatelessWidget {
  final TimeSlotModel slot;
  final TimeSlotController controller;
  final VoidCallback onEditPressed;

  const TimeSlotListItem({
    Key? key,
    required this.slot,
    required this.controller,
    required this.onEditPressed,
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
                slot.slots,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: onEditPressed,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete Time Slot",
                  middleText: "Are you sure you want to delete '${slot.slots}'?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  onConfirm: () {
                    Get.back();
                    controller.deleteTimeSlot(slot.id);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}