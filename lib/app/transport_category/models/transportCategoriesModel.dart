

import 'dart:convert';

List<TransportCategoryModel> transportCategoryModelFromJson(String str) =>
    List<TransportCategoryModel>.from(
        json.decode(str).map((x) => TransportCategoryModel.fromJson(x)));

// Function to encode a single TransportCategoryModel to a JSON string
String transportCategoryModelToJson(TransportCategoryModel data) =>
    json.encode(data.toJson());

class TransportCategoryModel {
  TransportCategoryModel({
    required this.id,
    required this.transportName,
  });

  int id;
  String transportName;

  // Factory constructor to create an instance from a map (JSON object)
  factory TransportCategoryModel.fromJson(Map<String, dynamic> json) =>
      TransportCategoryModel(
        id: json["Id"],
        transportName: json["TransportName"],
      );

  // Method to convert an instance to a map (JSON object)
  Map<String, dynamic> toJson() => {
        "Id": id,
        "TransportName": transportName,
      };
}

