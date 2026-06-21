import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/remaining_seat_controller.dart';
import '../models/remaining_seat_model.dart';

class RemainingSeatListItem extends StatelessWidget {
  final RemainingSeatModel seat;
  final RemainingSeatController controller;
  final VoidCallback onEditPressed; // Add this required callback

  const RemainingSeatListItem({
    Key? key,
    required this.seat,
    required this.controller,
    required this.onEditPressed, // Add to constructor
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
                '${seat.remainingSeats} Seat${seat.remainingSeats == 1 ? '' : 's'}', // Improved text
                style: const TextStyle(fontSize: 16),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              // The button now calls the function passed from the parent screen
              onPressed: onEditPressed,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete Entry",
                  middleText: "Are you sure you want to delete this entry?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  onConfirm: () {
                    Get.back();
                    controller.deleteRemainingSeat(seat.id);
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