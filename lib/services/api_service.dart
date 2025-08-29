//task 1.1: Use API: https://jsonplaceholder.typicode.com/users
//task 1.3: In api_service.dart, implement Future<List<Contact>> fetchContacts()
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/contact.dart';

class ApiService {
  static const String url = 'https://jsonplaceholder.typicode.com/users';

  static Future<List<Contact>> fetchContacts() async{
    final response = await http.get(Uri.parse(url));
    if(response.statusCode == 200){
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json)=>Contact.fromJson(json)).toList();
    }else{
      throw Exception('Error');
    }
  }
}