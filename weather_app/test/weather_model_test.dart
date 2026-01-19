import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Adjust this import if your project name is different from 'weather_app'
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    // Realistic Manila sample data from OpenWeatherMap API
    // This matches the structure expected by WeatherService
    final Map<String, dynamic> manilaWeatherJson = {
      "coord": {"lon": 120.9822, "lat": 14.5995},
      "weather": [
        {
          "id": 803,
          "main": "Clouds",
          "description": "broken clouds",
          "icon": "04d"
        }
      ],
      "base": "stations",
      "main": {
        "temp": 31.5,
        "feels_like": 35.2,
        "temp_min": 30.0,
        "temp_max": 33.0,
        "pressure": 1008,
        "humidity": 62
      },
      "visibility": 10000,
      "wind": {"speed": 4.12, "deg": 80},
      "clouds": {"all": 75},
      "dt": 1705020000,
      "sys": {
        "type": 1,
        "id": 7905,
        "country": "PH",
        "sunrise": 1704973400,
        "sunset": 1705017200
      },
      "timezone": 28800,
      "id": 1701668,
      "name": "Manila",
      "cod": 200
    };

    test('Weather.fromJson should correctly parse Manila API data', () {
      // Act: Convert JSON map to Weather object
      final weather = Weather.fromJson(manilaWeatherJson);

      // Assert: Verify the data matches the JSON
      expect(weather.cityName, equals('Manila'));
      expect(weather.temperature, equals(31.5));
      expect(weather.mainCondition, equals('Clouds'));
    });

    test('Weather.fromJson should handle integer values for temperature', () {
      // OpenWeatherMap sometimes returns integers (e.g. 30 instead of 30.0)
      // This test ensures your model uses .toDouble() or num parsing
      final Map<String, dynamic> jsonWithInt = Map.from(manilaWeatherJson);
      jsonWithInt['main']['temp'] = 32;

      // Act
      final weather = Weather.fromJson(jsonWithInt);

      // Assert
      expect(weather.temperature, equals(32.0));
      expect(weather.temperature, isA<double>());
    });
  });
}
