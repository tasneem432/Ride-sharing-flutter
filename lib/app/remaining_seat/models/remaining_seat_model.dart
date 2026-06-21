import 'dart:convert';

List<RemainingSeatModel> remainingSeatModelFromJson(String str) =>
    List<RemainingSeatModel>.from(
        json.decode(str).map((x) => RemainingSeatModel.fromJson(x)));

String remainingSeatModelToJson(RemainingSeatModel data) =>
    json.encode(data.toJson());

class RemainingSeatModel {
  RemainingSeatModel({
    required this.id,
    required this.remainingSeats,
  });

  int id;
  int remainingSeats;

  factory RemainingSeatModel.fromJson(Map<String, dynamic> json) =>
      RemainingSeatModel(
        id: json["Id"],
        remainingSeats: json["RemainingSeats"],
      );

  Map<String, dynamic> toJson() => {
        "Id": id,
        "RemainingSeats": remainingSeats,
      };
}