import 'package:material_ui/material_ui.dart';

import '../constants/bd_divisions.dart';
import '../models/weather_forecast.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({
    super.key,
    required this.service,
  });

  final WeatherService service;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  BdDivision _selectedDivision = bdDivisions.first;
  bool _isLoading = true;
  String? _error;
  WeatherForecast? _forecast;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather({bool forceSample = false}) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final forecast = forceSample
          ? await widget.service.loadSampleForecast(_selectedDivision)
          : await widget.service.fetchForecast(_selectedDivision);
      if (!mounted) return;
      setState(() {
        _forecast = forecast;
        _isLoading = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _error = err.toString();
        _isLoading = false;
      });
    }
  }

  IconData _iconForWeatherCode(int code) {
    if (code == 0) return Icons.wb_sunny_outlined;
    if (code <= 3) return Icons.cloud_outlined;
    if (code == 45 || code == 48) return Icons.foggy;
    if (code >= 95) return Icons.thunderstorm_outlined;
    return Icons.grain;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Abohawa BD'),
        actions: [
          Semantics(
            label: 'Refresh weather forecast',
            button: true,
            child: IconButton(
              tooltip: 'Refresh forecast',
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              onPressed: () => _loadWeather(),
              icon: const Icon(Icons.refresh),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: DropdownButtonFormField<BdDivision>(
                  initialValue: _selectedDivision,
                  decoration: const InputDecoration(
                    labelText: 'Bangladesh Division',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_city),
                  ),
                  items: bdDivisions
                      .map(
                        (division) => DropdownMenuItem<BdDivision>(
                          value: division,
                          child: Text(division.name),
                        ),
                      )
                      .toList(),
                  onChanged: (division) {
                    if (division == null) return;
                    setState(() {
                      _selectedDivision = division;
                    });
                    _loadWeather();
                  },
                ),
              ),
              Expanded(child: _buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 48),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: () => _loadWeather(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                  OutlinedButton(
                    onPressed: () => _loadWeather(forceSample: true),
                    child: const Text('Use sample data'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    final forecast = _forecast;
    if (forecast == null || forecast.daily.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wb_cloudy_outlined, size: 48),
              const SizedBox(height: 12),
              const Text('No forecast data returned for this division.'),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => _loadWeather(),
                child: const Text('Reload'),
              ),
            ],
          ),
        ),
      );
    }

    final condition = WeatherForecast.describeWeatherCode(forecast.weatherCode);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (forecast.isSampleData)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              color: Theme.of(context).colorScheme.tertiaryContainer,
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.info_outline),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Showing bundled sample forecast data (offline mode).',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _iconForWeatherCode(forecast.weatherCode),
                      size: 40,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${forecast.divisionName} Division',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(condition),
                        ],
                      ),
                    ),
                    Text(
                      '${forecast.temperatureC.toStringAsFixed(1)}°C',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    _StatChip(
                      icon: Icons.water_drop_outlined,
                      label: 'Humidity: ${forecast.humidityPercent}%',
                    ),
                    _StatChip(
                      icon: Icons.air,
                      label:
                          'Wind: ${forecast.windSpeedKmh.toStringAsFixed(1)} km/h',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '7-Day Forecast',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        for (final day in forecast.daily)
          Card(
            child: ListTile(
              leading: Icon(_iconForWeatherCode(day.weatherCode)),
              title: Text(day.date),
              subtitle: Text(
                WeatherForecast.describeWeatherCode(day.weatherCode),
              ),
              trailing: Text(
                '${day.minTempC.toStringAsFixed(0)}° / ${day.maxTempC.toStringAsFixed(0)}°C',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}
