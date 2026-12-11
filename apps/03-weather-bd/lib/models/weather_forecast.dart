class DailyForecast {
  const DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.maxTempC,
    required this.minTempC,
  });

  final String date;
  final int weatherCode;
  final double maxTempC;
  final double minTempC;
}

class WeatherForecast {
  const WeatherForecast({
    required this.divisionName,
    required this.temperatureC,
    required this.humidityPercent,
    required this.windSpeedKmh,
    required this.weatherCode,
    required this.daily,
    this.isSampleData = false,
  });

  factory WeatherForecast.fromJson(
    Map<String, dynamic> json, {
    required String divisionName,
    bool isSampleData = false,
  }) {
    final current = json['current'] as Map<String, dynamic>? ?? const {};
    final daily = json['daily'] as Map<String, dynamic>? ?? const {};

    final dates = (daily['time'] as List<dynamic>? ?? const []).cast<String>();
    final codes = (daily['weather_code'] as List<dynamic>? ?? const [])
        .map((e) => (e as num).toInt())
        .toList();
    final maxTemps =
        (daily['temperature_2m_max'] as List<dynamic>? ?? const [])
            .map((e) => (e as num).toDouble())
            .toList();
    final minTemps =
        (daily['temperature_2m_min'] as List<dynamic>? ?? const [])
            .map((e) => (e as num).toDouble())
            .toList();

    final count = [
      dates.length,
      codes.length,
      maxTemps.length,
      minTemps.length,
    ].reduce((a, b) => a < b ? a : b);

    final dailyList = List<DailyForecast>.generate(
      count,
      (i) => DailyForecast(
        date: dates[i],
        weatherCode: codes[i],
        maxTempC: maxTemps[i],
        minTempC: minTemps[i],
      ),
    );

    return WeatherForecast(
      divisionName: divisionName,
      temperatureC: (current['temperature_2m'] as num?)?.toDouble() ?? 0.0,
      humidityPercent: (current['relative_humidity_2m'] as num?)?.toInt() ?? 0,
      windSpeedKmh: (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0,
      weatherCode: (current['weather_code'] as num?)?.toInt() ?? 0,
      daily: dailyList,
      isSampleData: isSampleData,
    );
  }

  final String divisionName;
  final double temperatureC;
  final int humidityPercent;
  final double windSpeedKmh;
  final int weatherCode;
  final List<DailyForecast> daily;
  final bool isSampleData;

  /// Maps WMO Open-Meteo weather codes into concise human-readable conditions.
  static String describeWeatherCode(int code) {
    if (code == 0) return 'Clear sky';
    if (code == 1 || code == 2) return 'Partly cloudy';
    if (code == 3) return 'Overcast';
    if (code == 45 || code == 48) return 'Foggy';
    if (code >= 51 && code <= 57) return 'Drizzle';
    if (code >= 61 && code <= 67) return 'Rain';
    if (code >= 71 && code <= 77) return 'Snow';
    if (code >= 80 && code <= 82) return 'Rain showers';
    if (code >= 95 && code <= 99) return 'Thunderstorm';
    return 'Unknown condition ($code)';
  }
}
