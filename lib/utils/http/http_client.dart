// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class AppHttpHelper {
//   static const String _baseUrl = 'https://fakestoreapi.com/products';

//   static Future<Map<String, dynamic>> get(String endpoint) async {
//     final response = await http.get(Uri.parse('$_baseUrl/$endpoint'));
//     return _handleResponse(response);
//   }

//   static Future<Map<String, dynamic>> post(
//       String endpoint, dynamic data) async {
//     final response = await http.post(
//       Uri.parse('$_baseUrl/$endpoint'),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode(data),
//     );
//     return _handleResponse(response);
//   }

//   static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
//     final response = await http.put(
//       Uri.parse('$_baseUrl/$endpoint'),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode(data),
//     );
//     return _handleResponse(response);
//   }

//   static Future<Map<String, dynamic>> delete(String endpoint) async {
//     final response = await http.delete(Uri.parse('$_baseUrl/$endpoint'));
//     return _handleResponse(response);
//   }

//   static Map<String, dynamic> _handleResponse(http.Response response) {
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load data: ${response.statusCode}');
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class AppHttpHelper {
  static const String _baseUrl = 'https://fakestoreapi.com/products';

  // Fetch all products
  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));
    return _handleResponse(response);
  }

  // Fetch a single product by ID
  static Future<Map<String, dynamic>> getProductById(String productId) async {
    final response = await http.get(Uri.parse('$_baseUrl/$productId'));
    return _handleSingleProductResponse(response);
  }

  // Post data (for example, adding a product)
  static Future<Map<String, dynamic>> post(String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleSingleProductResponse(response);
  }

  // Put data (for example, updating a product)
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleSingleProductResponse(response);
  }

  // Delete data (for example, deleting a product)
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$endpoint'));
    return _handleSingleProductResponse(response);
  }

  // Handle response for list of products
  static List<dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  // Handle response for a single product
  static Map<String, dynamic> _handleSingleProductResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load product: ${response.statusCode}');
    }
  }
}
