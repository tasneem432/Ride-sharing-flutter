import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ride_sharing/general/apis/apis.dart'; 
import '../models/area_model.dart';

class AreaService {
  // GET: Fetch all areas
  static Future<List<AreaModel>> getAreas() async {
    final response = await http.get(Uri.parse(Apis.areasApi));

    print('GET Areas Status Code: ${response.statusCode}');

    if (response.statusCode == 200) {
      return areaModelFromJson(response.body);
    } else {
      throw Exception('Failed to load areas. Status code: ${response.statusCode}');
    }
  }

  // POST: Add a new area
  static Future<AreaModel> addArea(String name) async {
    final url = Uri.parse(Apis.areasApi);
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'AreaName': name});
    
    final response = await http.post(url, headers: headers, body: body);

    print('POST Area Status Code: ${response.statusCode}');
    
    if (response.statusCode == 201) { // 201 Created is typical
      return AreaModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add area. Status code: ${response.statusCode}');
    }
  }

  // PUT: Update an existing area
  static Future<void> updateArea(int id, String name) async {
    final url = Uri.parse('${Apis.areasApi}/$id');
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'Id': id, 'AreaName': name});
    
    final response = await http.put(url, headers: headers, body: body);

    print('PUT Area Status Code: ${response.statusCode}');
    
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to update area. Status code: ${response.statusCode}');
    }
  }

  // DELETE: Delete an existing area
  static Future<void> deleteArea(int id) async {
    final url = Uri.parse('${Apis.areasApi}/$id');
    
    final response = await http.delete(url);

    print('DELETE Area Status Code: ${response.statusCode}');

    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to delete area. Status code: ${response.statusCode}');
    }
  }
}