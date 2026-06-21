

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ride_sharing/app/transport_category/models/transportCategoriesModel.dart';
import 'package:ride_sharing/general/apis/apis.dart';

class TransportCategoryService {
  // --- No longer need _baseUrl, we will use the full path from Apis class directly ---

  static Future<List<TransportCategoryModel>> getCategories() async {
    try {
      final response = await http.get(Uri.parse(Apis.transportCategoriesApi));
      
      print('GET Response Status Code: ${response.statusCode}');
      print('GET Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return transportCategoryModelFromJson(response.body);
      } else {
        throw Exception('Failed to load transport categories. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getCategories: $e');
      rethrow; // Re-throw the exception to be caught by the controller
    }
  }

  // POST: Add a new transport category
  static Future<TransportCategoryModel> addCategory(String name) async {
    // FIX: Use the correct API constant, don't rebuild the URL manually.
    final url = Uri.parse(Apis.transportCategoriesApi);
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'TransportName': name});

    print('--- Adding Category ---');
    print('URL: $url');
    print('Body: $body');

    final response = await http.post(url, headers: headers, body: body);

    print('POST Response Status Code: ${response.statusCode}');
    print('POST Response Body: ${response.body}');

    if (response.statusCode == 201) { // 201 Created is typical for a successful POST
      return TransportCategoryModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add category. Status code: ${response.statusCode}');
    }
  }

  // PUT: Update an existing transport category
  static Future<void> updateCategory(int id, String name) async {
    // FIX: Append the ID to the correct API constant.
    final url = Uri.parse('${Apis.transportCategoriesApi}/$id');
    final headers = {'Content-Type': 'application/json; charset=UTF-8'};
    final body = jsonEncode({'Id': id, 'TransportName': name});

    print('--- Updating Category ---');
    print('URL: $url');
    print('Body: $body');
    
    final response = await http.put(url, headers: headers, body: body);

    print('PUT Response Status Code: ${response.statusCode}');
    print('PUT Response Body: ${response.body}');

    if (response.statusCode != 204 && response.statusCode != 200) { // 204 No Content is common for PUT
      throw Exception('Failed to update category. Status code: ${response.statusCode}');
    }
  }

  // DELETE: Delete a transport category
  static Future<void> deleteCategory(int id) async {
    // FIX: Append the ID to the correct API constant.
    final url = Uri.parse('${Apis.transportCategoriesApi}/$id');

    print('--- Deleting Category ---');
    print('URL: $url');

    final response = await http.delete(url);

    print('DELETE Response Status Code: ${response.statusCode}');
    print('DELETE Response Body: ${response.body}');

    if (response.statusCode != 204 && response.statusCode != 200) { // 204 No Content is common for DELETE
       throw Exception('Failed to delete category. Status code: ${response.statusCode}');
    }
  }
}