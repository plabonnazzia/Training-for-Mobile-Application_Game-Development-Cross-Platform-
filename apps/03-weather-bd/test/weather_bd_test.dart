import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:abohawa_bd/constants/bd_divisions.dart';
import 'package:abohawa_bd/main.dart';
import 'package:abohawa_bd/models/weather_forecast.dart';
import 'package:abohawa_bd/services/weather_service.dart';

const String _samplePayload = '''
{
  "current": {
    "temperature_2m": 28.5,
    "relative_humidity_2m": 74,
    "wind_speed_10m": 12.2,
    "weather_code": 2
  },
  "daily": {
    "time": ["2026-12-11","2026-12-12","2026-12-13","2026-12-14","2026-12-15","2026-12-16","2026-12-17"],
    "weather_code": [2, 1, 0, 61, 3, 2, 0],
    "temperature_2m_max": [30.0, 30.2, 31.0, 27.0, 28.0, 29.0, 29.5],
    "temperature_2m_min": [18.0, 18.2, 17.8, 19.0, 18.5, 18.1, 17.7]
  }
}
''';

class _FakeWeatherService implements WeatherService {
  _FakeWeatherService({required this.onFetch});

  final Future<WeatherForecast> Function(BdDivision division) onFetch;

  @override
  Future<WeatherForecast> fetchForecast(BdDivision division) => onFetch(division);

  @override
  Future<WeatherForecast> loadSampleForecast(BdDivision division) async {
    return WeatherForecast.fromJson(
      jsonDecode(_samplePayload) as Map<String, dynamic>,
      divisionName: division.name,
      isSampleData: true,
    );
  }
}

void main() {
  test('1. bdDivisions contains all 8 divisions of Bangladesh', () {
    expect(bdDivisions.length, 8);
    expect(
      bdDivisions.map((d) => d.name),
      containsAll([
        'Dhaka',
        'Chattogram',
        'Rajshahi',
        'Khulna',
        'Barishal',
        'Sylhet',
        'Rangpur',
        'Mymensingh',
      ]),
    );
  });

  test('2. WeatherForecast.fromJson parses current stats and 7-day forecast',
      () {
    final forecast = WeatherForecast.fromJson(
      jsonDecode(_samplePayload) as Map<String, dynamic>,
      divisionName: 'Chattogram',
    );

    expect(forecast.divisionName, 'Chattogram');
    expect(forecast.temperatureC, 28.5);
    expect(forecast.humidityPercent, 74);
    expect(forecast.windSpeedKmh, 12.2);
    expect(forecast.daily.length, 7);
    expect(forecast.daily[3].weatherCode, 61);
  });

  test('3. WeatherForecast.describeWeatherCode maps WMO codes accurately', () {
    expect(WeatherForecast.describeWeatherCode(0), 'Clear sky');
    expect(WeatherForecast.describeWeatherCode(2), 'Partly cloudy');
    expect(WeatherForecast.describeWeatherCode(45), 'Foggy');
    expect(WeatherForecast.describeWeatherCode(61), 'Rain');
    expect(WeatherForecast.describeWeatherCode(95), 'Thunderstorm');
    expect(
      WeatherForecast.describeWeatherCode(999),
      'Unknown condition (999)',
    );
  });

  test('4. OpenMeteoWeatherService queries coordinates via MockClient',
      () async {
    final service = OpenMeteoWeatherService(
      useMock: false,
      client: MockClient((request) async {
        expect(request.url.host, 'api.open-meteo.com');
        expect(request.url.queryParameters['timezone'], 'Asia/Dhaka');
        return http.Response(_samplePayload, 200);
      }),
    );

    final forecast = await service.fetchForecast(bdDivisions[1]);
    expect(forecast.divisionName, 'Chattogram');
    expect(forecast.isSampleData, isFalse);
    expect(forecast.daily.length, 7);
  });

  test('5. OpenMeteoWeatherService uses bundled sample JSON when useMock=true',
      () async {
    final service = OpenMeteoWeatherService(
      useMock: true,
      client: MockClient((_) async => throw StateError('No network')),
      assetLoader: (_) async => _samplePayload,
    );

    final forecast = await service.fetchForecast(bdDivisions.first);
    expect(forecast.isSampleData, isTrue);
    expect(forecast.divisionName, 'Dhaka');
  });

  test('6. OpenMeteoWeatherService throws WeatherException on HTTP error',
      () async {
    final service = OpenMeteoWeatherService(
      useMock: false,
      client: MockClient((_) async => http.Response('Server Error', 500)),
    );

    await expectLater(
      service.fetchForecast(bdDivisions.first),
      throwsA(isA<WeatherException>()),
    );
  });

  testWidgets('7. WeatherScreen shows loading indicator while awaiting data',
      (tester) async {
    final completer = Completer<WeatherForecast>();
    final service = _FakeWeatherService(onFetch: (_) => completer.future);

    await tester.pumpWidget(AbohawaBdApp(service: service));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(
      WeatherForecast.fromJson(
        jsonDecode(_samplePayload) as Map<String, dynamic>,
        divisionName: 'Dhaka',
      ),
    );
    await tester.pumpAndSettle();
  });

  testWidgets('8. WeatherScreen shows empty state when daily list is empty',
      (tester) async {
    final service = _FakeWeatherService(
      onFetch: (division) async => WeatherForecast(
        divisionName: division.name,
        temperatureC: 25,
        humidityPercent: 60,
        windSpeedKmh: 5,
        weatherCode: 0,
        daily: const [],
      ),
    );

    await tester.pumpWidget(AbohawaBdApp(service: service));
    await tester.pumpAndSettle();

    expect(
      find.text('No forecast data returned for this division.'),
      findsOneWidget,
    );
  });

  testWidgets(
      '9. WeatherScreen displays error with Retry and falls back to sample data',
      (tester) async {
    int calls = 0;
    final service = _FakeWeatherService(
      onFetch: (division) async {
        calls++;
        if (calls == 1) {
          throw const WeatherException('Timeout');
        }
        return WeatherForecast.fromJson(
          jsonDecode(_samplePayload) as Map<String, dynamic>,
          divisionName: division.name,
        );
      },
    );

    await tester.pumpWidget(AbohawaBdApp(service: service));
    await tester.pumpAndSettle();

    expect(find.text('Timeout'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Dhaka Division'), findsOneWidget);
    expect(find.text('28.5°C'), findsOneWidget);
  });

  testWidgets(
      '10. Selecting another division from dropdown reloads 7-day forecast',
      (tester) async {
    final service = _FakeWeatherService(
      onFetch: (division) async => WeatherForecast.fromJson(
        jsonDecode(_samplePayload) as Map<String, dynamic>,
        divisionName: division.name,
      ),
    );

    await tester.pumpWidget(AbohawaBdApp(service: service));
    await tester.pumpAndSettle();
    expect(find.text('Dhaka Division'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<BdDivision>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sylhet').last);
    await tester.pumpAndSettle();

    expect(find.text('Sylhet Division'), findsOneWidget);
    expect(find.text('7-Day Forecast'), findsOneWidget);
    expect(find.text('2026-12-11'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('2026-12-17'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('2026-12-17'), findsOneWidget);
  });
}
