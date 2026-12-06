import 'dart:convert' as convert;

import 'package:http/http.dart' as http;

import '../models/product.dart';
class ApiManager {
  static Future<List<Products>?> getProducts()async{
    try{
      var url = Uri.parse('https://dummyjson.com/products');
      var response = await http.get(url);
      if(response.statusCode == 200){
        var json= await convert.jsonDecode(response.body);
return  Product.fromJson(json).products;
      }
    }catch(e){
      rethrow;
    }
  }
}