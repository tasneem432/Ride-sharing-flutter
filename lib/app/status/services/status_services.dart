import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ride_sharing/general/apis/apis.dart'; // Make sure this import is correct
import '../models/status_model.dart';

class StatusService {
  // GET: Fetch all statuses
  static Future<List<StatusModel>> getStatuses() async {
    final response = await http.get(Uri.parse(Apis.statusApi));
    if (response.statusCode == 200) {
      return statusModelFromJson(response.body);
    } else {
      throw Exception('Failed to load statuses');
    }
  }

  // POST: Add a new status
  static Future<StatusModel> addStatus(String status) async {
    final url = Uri.parse(Apis.statusApi);
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'CurrentStatus': status});
    
    final response = await http.post(url, headers: headers, body: body);
    if (response.statusCode == 201) {
      return StatusModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add status');
    }
  }

  // PUT: Update an existing status
  static Future<void> updateStatus(int id, String status) async {
    final url = Uri.parse('${Apis.statusApi}/$id');
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'Id': id, 'CurrentStatus': status});
    
    final response = await http.put(url, headers: headers, body: body);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to update status');
    }
  }

  // DELETE: Delete an existing status
  static Future<void> deleteStatus(int id) async {
    final url = Uri.parse('${Apis.statusApi}/$id');
    final response = await http.delete(url);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to delete status');
    }
  }
}