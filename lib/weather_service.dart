import 'dart:async' as dart_async;
import 'dart:convert';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

// Exceptions typées pour chaque cas d'erreur
class CityNotFoundException implements Exception {}
class NoInternetException implements Exception {}
class InvalidApiKeyException implements Exception {}
class RateLimitException implements Exception {}
class ServerException implements Exception {
  final int statusCode;
  const ServerException(this.statusCode);
}
class RequestTimeoutException implements Exception {}
class WeatherParseException implements Exception {}

class WeatherData {
  final String city;
  final double temp;
  final String description;
  final double wind;
  final double humidity;
  final double feelsLike;
  final String iconCode;

  const WeatherData({
    required this.city,
    required this.temp,
    required this.description,
    required this.wind,
    required this.humidity,
    required this.feelsLike,
    required this.iconCode,
  });
}

class WeatherService {
  static final String _apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';

  static Future<WeatherData> fetchWeather(String city) async {
    if (_apiKey.isEmpty) throw InvalidApiKeyException();

    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric&lang=fr',
    );

    late http.Response response;

    try {
      response = await http.get(url).timeout(const Duration(seconds: 10));
    } on SocketException {
      throw NoInternetException();
    } on HandshakeException {
      throw NoInternetException();
    } on dart_async.TimeoutException {
      throw RequestTimeoutException();
    }

    try {
      final data = jsonDecode(response.body) as Map<String, dynamic>;

      switch (response.statusCode) {
        case 200:
          return WeatherData(
            city:        data['name'] as String,
            temp:        (data['main']['temp'] as num).toDouble(),
            description: data['weather'][0]['description'] as String,
            wind:        (data['wind']['speed'] as num).toDouble(),
            humidity:    (data['main']['humidity'] as num).toDouble(),
            feelsLike:   (data['main']['feels_like'] as num).toDouble(),
            iconCode:    data['weather'][0]['icon'] as String,
          );
        case 401:
          throw InvalidApiKeyException();
        case 404:
          throw CityNotFoundException();
        case 429:
          throw RateLimitException();
        default:
          throw ServerException(response.statusCode);
      }
    } on FormatException {
      throw WeatherParseException();
    }
  }
}
