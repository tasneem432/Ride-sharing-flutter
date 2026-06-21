
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ride_sharing/app/remaining_seat/widgets/remaining_seat_item.dart';
import '../controllers/remaining_seat_controller.dart';
import '../models/remaining_seat_model.dart';

class RemainingSeatScreen extends StatelessWidget {
  static const pageRoute = "/remaining-seats";
  const RemainingSeatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RemainingSeatController controller = Get.put(RemainingSeatController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Remaining Seats"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add new"),
              onPressed: () {
                // This call is now valid because the function is in this file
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
                } else if (controller.seatList.isEmpty) {
                  return const Center(child: Text("No entries found."));
                } else {
                  return ListView.builder(
                    itemCount: controller.seatList.length,
                    itemBuilder: (context, index) {
                      final seat = controller.seatList[index];
                      return RemainingSeatListItem(
                        seat: seat,
                        controller: controller,
                        // We pass the edit action down to the list item
                        onEditPressed: () {
                          _showAddEditDialog(context, controller, seat: seat);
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

// THE DIALOG FUNCTION NOW LIVES HERE, IN THE MAIN SCREEN FILE
void _showAddEditDialog(BuildContext context, RemainingSeatController controller, {RemainingSeatModel? seat}) {
  final textController = TextEditingController(text: seat?.remainingSeats.toString() ?? '');
  final isEditing = seat != null;

  Get.defaultDialog(
    title: isEditing ? "Edit Seats" : "Add New Entry",
    content: Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: textController,
        decoration: const InputDecoration(labelText: "Number of Seats"),
        keyboardType: TextInputType.number,
        autofocus: true,
      ),
    ),
    textConfirm: "Save",
    textCancel: "Cancel",
    onConfirm: () {
      final seats = int.tryParse(textController.text.trim());
      if (seats != null && seats >= 0) {
        if (isEditing) {
          controller.updateRemainingSeat(seat.id, seats);
        } else {
          controller.addRemainingSeat(seats);
        }
        Get.back();
      } else {
        Get.snackbar("Invalid Input", "Please enter a valid non-negative number.");
      }
    },
  );
}