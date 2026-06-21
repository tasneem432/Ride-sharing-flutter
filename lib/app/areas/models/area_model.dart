import 'dart:convert';

// Helper function to parse a list of AreaModel from a JSON string
List<AreaModel> areaModelFromJson(String str) => List<AreaModel>.from(
    json.decode(str).map((x) => AreaModel.fromJson(x)));

// Helper function to encode a single AreaModel to a JSON string
String areaModelToJson(AreaModel data) => json.encode(data.toJson());

class AreaModel {
  AreaModel({
    required this.id,
    required this.areaName,
  });

  int id;
  String areaName;

  factory AreaModel.fromJson(Map<String, dynamic> json) => AreaModel(
        id: json["Id"],
        areaName: json["AreaName"],
      );

  Map<String, dynamic> toJson() => {
        "Id": id,
        "AreaName": areaName,
      };
}