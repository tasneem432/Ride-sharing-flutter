import 'dart:convert';

List<TimeSlotModel> timeSlotModelFromJson(String str) =>
    List<TimeSlotModel>.from(json.decode(str).map((x) => TimeSlotModel.fromJson(x)));

String timeSlotModelToJson(TimeSlotModel data) => json.encode(data.toJson());

class TimeSlotModel {
  TimeSlotModel({
    required this.id,
    required this.slots,
  });

  int id;
  String slots;

  // IMPORTANT: The keys here ("id", "slots") must exactly match your camelCase JSON
  factory TimeSlotModel.fromJson(Map<String, dynamic> json) => TimeSlotModel(
        id: json["Id"],
        slots: json["Slots"],
      );

  Map<String, dynamic> toJson() => {
        "Id": id,
        "Slots": slots,
      };
}