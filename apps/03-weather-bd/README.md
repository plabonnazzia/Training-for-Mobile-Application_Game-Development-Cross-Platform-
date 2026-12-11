# C3 — Abohawa BD (`apps/03-weather-bd`)

A single-screen Bangladesh weather forecast app powered by Open-Meteo (with bundled offline sample fallback).

## Origin
**MY EXTENSION (not in outline)** — a personal extension built from Days 27–32 asynchronous networking and JSON modeling topics (not assigned in the public course outline).

## Purpose
Provide an instant division-level weather dashboard for Bangladesh's 8 administrative divisions without requiring any API key, while demonstrating clean error/empty/loading state handling and WMO weather-code mapping.

## Features
- Division selector dropdown covering all **8 divisions** (`Dhaka`, `Chattogram`, `Rajshahi`, `Khulna`, `Barishal`, `Sylhet`, `Rangpur`, `Mymensingh`) using approximate division HQ coordinates in `lib/constants/bd_divisions.dart`.
- Current temperature (`°C`), humidity (`%`), wind speed (`km/h`), and WMO weather condition description + icon.
- 7-day daily min/max forecast list.
- Zero-API-key Open-Meteo integration plus `--dart-define=USE_MOCK=true` and an interactive `"Use sample data"` fallback button when offline.
- `Semantics` labels and minimum `48dp` touch targets on controls.

## Course Days Used
- Days 27–32 concepts (extended): `Future`, `async`/`await`, `package:http`, JSON model parsing, and remote-data UI states.

## How To Run

Run live against Open-Meteo (no API key needed):
```bash
cd apps/03-weather-bd
flutter pub get
flutter run
```

Run offline with bundled sample JSON (`assets/sample_weather.json`):
```bash
flutter run --dart-define=USE_MOCK=true
```

Run analyzer and unit/widget tests (zero live network calls):
```bash
flutter analyze
flutter test
```

## Architecture Note
- `lib/constants/bd_divisions.dart`: Immutable `BdDivision` entries with documented approximate HQ coordinates.
- `lib/models/weather_forecast.dart`: `WeatherForecast`, `DailyForecast`, and static `describeWeatherCode(int)` mapper.
- `lib/services/weather_service.dart`: `WeatherService` abstraction + `OpenMeteoWeatherService` accepting an injectable `http.Client`, `useMock` flag, and `assetLoader`.
- `lib/screens/weather_screen.dart`: Responsive single-screen UI handling loading, error+retry, sample fallback, empty, and 7-day forecast states.

## Known Limitations
- Coordinates represent approximate division headquarters cities rather than GPS location or sub-district stations.
- Forecast text is English-only in this extension app.

## Screenshot Placeholders
See [screenshots/README.md](../../screenshots/README.md):
- `c3-forecast.png`

---

## Case Study

- **Problem**: Many beginner weather tutorials depend on third-party keys (like OpenWeatherMap) that expire or block unauthenticated demo users.
- **Approach**: Selected Open-Meteo's keyless forecast API for Bangladesh's 8 divisions and paired it with a bundled Open-Meteo JSON snapshot so demos and tests work both online and completely offline.
- **Architecture Decisions**: Kept division coordinates in one documented constants file and abstracted `WeatherService` so `MockClient` and fake services test all four UI states (loading, empty, error+retry, data) deterministically.
- **Challenges**: Aligning Open-Meteo's parallel `daily` arrays (`time`, `weather_code`, `temperature_2m_max`, `temperature_2m_min`) safely if lengths ever differ.
- **Lessons Learned**: Computing the minimum array length across parallel API lists inside `fromJson` prevents `RangeError` crashes on malformed payloads.
