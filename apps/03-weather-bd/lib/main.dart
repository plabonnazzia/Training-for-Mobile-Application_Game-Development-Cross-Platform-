import 'package:material_ui/material_ui.dart';

import 'screens/weather_screen.dart';
import 'services/weather_service.dart';

void main() {
  runApp(AbohawaBdApp(service: OpenMeteoWeatherService()));
}

class AbohawaBdApp extends StatelessWidget {
  const AbohawaBdApp({
    super.key,
    required this.service,
  });

  final WeatherService service;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abohawa BD — Weather',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: WeatherScreen(service: service),
    );
  }
}
