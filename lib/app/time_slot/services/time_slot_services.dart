import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ride_sharing/general/apis/apis.dart'; // Make sure this import is correct
import '../models/time_slot_model.dart';

class TimeSlotService {
  // GET: Fetch all time slots
  static Future<List<TimeSlotModel>> getTimeSlots() async {
    final response = await http.get(Uri.parse(Apis.timeSlotApi));
    if (response.statusCode == 200) {
      return timeSlotModelFromJson(response.body);
    } else {
      throw Exception('Failed to load time slots');
    }
  }

  // POST: Add a new time slot
  static Future<TimeSlotModel> addTimeSlot(String slots) async {
    final url = Uri.parse(Apis.timeSlotApi);
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    // Note the camelCase key to match the model
    final body = jsonEncode({'Slots': slots});
    
    final response = await http.post(url, headers: headers, body: body);
    if (response.statusCode == 201) {
      return TimeSlotModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add time slot');
    }
  }

  // PUT: Update an existing time slot
  static Future<void> updateTimeSlot(int id, String slots) async {
    final url = Uri.parse('${Apis.timeSlotApi}/$id');
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    // Note the camelCase keys
    final body = jsonEncode({'Id': id, 'Slots': slots});
    
    final response = await http.put(url, headers: headers, body: body);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to update time slot');
    }
  }

  // DELETE: Delete an existing time slot
  static Future<void> deleteTimeSlot(int id) async {
    final url = Uri.parse('${Apis.timeSlotApi}/$id');
    final response = await http.delete(url);
    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Failed to delete time slot');
    }
  }
}