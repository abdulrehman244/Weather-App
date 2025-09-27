import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String apikey = "e85e0a722eeb49f8864101918252709";

class WeatherApiService {
  final String _baseUrl = "https://api.weatherapi.com/v1";

  Future<Map<String, dynamic>> getHourlyForcast(String location) async{
    final url = Uri.parse("$_baseUrl/forecast.json?key=$apikey&q=$location&days=7");

    final res = await http.get(url);
    if (res.statusCode != 200) {      
      throw Exception("Failed to fetch data: ${res.body})");
    }
    final data = json.decode(res.body);
     
    if (data.containsKey('error')) {
      throw Exception(data['error']['message'] ?? 'Invalid location');
    }
return data;



  }

  Future<List<Map<String, dynamic>>> getPastSevenDaysWeather(String location) async{

    final List<Map<String, dynamic>> pastWeather = [];
    final today = DateTime.now();

    for (int  i = 1; i < 7; i++) {
      final data = today. subtract(Duration(days: i));
      final formattedDate = "${data.year}-${data.month.toString().padLeft(2,"0")}-${data.day.toString().padLeft(2, "0")}";

      final url = Uri.parse("$_baseUrl/history.json?key=$apikey&q=$location&dt=$formattedDate");

      final res = await http.get(url);

    if (res.statusCode == 200) {      
    final data = json.decode(res.body);
     
    if (data.containsKey('error')) {
      throw Exception(data['error']['message'] ?? 'Invalid location');
    }
    if (data['forecast']?['forecastday'] != null) {
      pastWeather.add(data);
      
    }else{
      debugPrint("Failed To Fatch Past Data For $formattedDate: ${res.body}");
    }
     
    }

    }
 
 
    
    
    
    
    return pastWeather;
  }

}
