import 'dart:convert';

List<StatusModel> statusModelFromJson(String str) => List<StatusModel>.from(
    json.decode(str).map((x) => StatusModel.fromJson(x)));

String statusModelToJson(StatusModel data) => json.encode(data.toJson());

class StatusModel {
  StatusModel({
    required this.id,
    required this.currentStatus,
  });

  int id;
  String currentStatus;

  // The keys "Id" and "CurrentStatus" match your API's PascalCase JSON
  factory StatusModel.fromJson(Map<String, dynamic> json) => StatusModel(
        id: json["Id"],
        currentStatus: json["CurrentStatus"],
      );

  Map<String, dynamic> toJson() => {
        "Id": id,
        "CurrentStatus": currentStatus,
      };
}