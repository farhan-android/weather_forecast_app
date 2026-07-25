import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../utils/constants.dart';

class WeatherService {
  Future<WeatherModel> fetchWeather(String cityName) async {
    // Step 1: City name ko coordinates mein convert karo (Geocoding)
    final geocodeUrl = Uri.parse(
      '${ApiConstants.geocodingBaseUrl}?name=$cityName&count=1',
    );

    final geocodeResponse = await http.get(geocodeUrl);

    if (geocodeResponse.statusCode != 200) {
      throw Exception('Something went wrong. Please try again.');
    }

    final geocodeData = jsonDecode(geocodeResponse.body);
    final results = geocodeData['results'];

    if (results == null || results.isEmpty) {
      throw Exception('City not found. Please check the spelling.');
    }

    final location = results[0];
    final double latitude = location['latitude'];
    final double longitude = location['longitude'];
    final String resolvedCityName = location['name'];
    final String country = location['country'] ?? '';

    // Step 2: Coordinates se current weather lao
    final weatherUrl = Uri.parse(
      '${ApiConstants.weatherBaseUrl}?latitude=$latitude&longitude=$longitude'
          '&current=temperature_2m,relative_humidity_2m,apparent_temperature,wind_speed_10m,weather_code'
          '&timezone=auto',
    );

    final weatherResponse = await http.get(weatherUrl).timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw Exception('Request timed out. Check your internet connection.'),
    );

    final weatherData = jsonDecode(weatherResponse.body);

    return WeatherModel.fromOpenMeteo(
      weatherJson: weatherData,
      cityName: resolvedCityName,
      country: country,
    );
  }
}