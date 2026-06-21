import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ride_sharing/general/apis/apis.dart'; // Make sure this import is correct
import '../models/remaining_seat_model.dart';

class RemainingSeatService {
  // GET: Fetch all remaining seats
  static Future<List<RemainingSeatModel>> getRemainingSeats() async {
    final response = await http.get(Uri.parse(Apis.remainingSeatApi));
    if (response.statusCode == 200) {
      return remainingSeatModelFromJson(response.body);
    } else {
      throw Exception('Failed to load remaining seats');
    }
  }

  // POST: Add a new remaining seat entry
  static Future<RemainingSeatModel> addRemainingSeat(int seats) async {
    final url = Uri.parse(Apis.remainingSeatApi);
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'RemainingSeats': seats});
    
    final response = await http.post(url, headers: headers, body: body);
    if (response.statusCode == 201) {
      return RemainingSeatModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add remaining seat');
    }
  }

  // PUT: Update an existing remaining seat entry
  static Future<void> updateRemainingSeat(int id, int seats) async {
    final url = Uri.parse('${Apis.remainingSeatApi}/$id');
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'Id': id, 'RemainingSeats': seats});
    
    final response = await http.put(url, headers: headers, body: body);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to update remaining seat');
    }
  }

  // DELETE: Delete an existing remaining seat entry
  static Future<void> deleteRemainingSeat(int id) async {
    final url = Uri.parse('${Apis.remainingSeatApi}/$id');
    final response = await http.delete(url);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to delete remaining seat');
    }
  }
}