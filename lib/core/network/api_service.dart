import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  Future<List<dynamic>?> getProducts()async{
    final Uri uri = Uri.parse("https://fakestoreapi.com/products");
    final response = await http.get(uri);
    if(response.statusCode == 200){
      final List<dynamic> data = jsonDecode(response.body);
     return data;
    }
    return null;
  }
}