import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = '4374002cdb2bf0797cf461017d5b0c77';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      // step 1: construct the complete API URL (Fixed typo: cityname -> cityName, netric -> metric)
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      // step 2: make the http get request
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      // step 3: check HTTP response status
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found, please check the spelling');
      } else {
        throw Exception('Failed to load Weather, status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }
}