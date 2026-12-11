import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

import '../constants/bd_divisions.dart';
import '../models/weather_forecast.dart';

abstract class WeatherService {
  Future<WeatherForecast> fetchForecast(BdDivision division);
  Future<WeatherForecast> loadSampleForecast(BdDivision division);
}

class OpenMeteoWeatherService implements WeatherService {
  OpenMeteoWeatherService({
    http.Client? client,
    bool? useMock,
    Future<String> Function(String path)? assetLoader,
  })  : _client = client ?? http.Client(),
        _useMock =
            useMock ?? const bool.fromEnvironment('USE_MOCK', defaultValue: false),
        _assetLoader = assetLoader ?? rootBundle.loadString;

  final http.Client _client;
  final bool _useMock;
  final Future<String> Function(String path) _assetLoader;

  @override
  Future<WeatherForecast> fetchForecast(BdDivision division) async {
    if (_useMock) {
      return loadSampleForecast(division);
    }

    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': division.latitude.toString(),
      'longitude': division.longitude.toString(),
      'current':
          'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'timezone': 'Asia/Dhaka',
    });

    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw WeatherException(
        'Open-Meteo returned HTTP ${response.statusCode}',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherForecast.fromJson(
      decoded,
      divisionName: division.name,
      isSampleData: false,
    );
  }

  @override
  Future<WeatherForecast> loadSampleForecast(BdDivision division) async {
    final raw = await _assetLoader('assets/sample_weather.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return WeatherForecast.fromJson(
      decoded,
      divisionName: division.name,
      isSampleData: true,
    );
  }
}

class WeatherException implements Exception {
  const WeatherException(this.message);
  final String message;

  @override
  String toString() => message;
}
