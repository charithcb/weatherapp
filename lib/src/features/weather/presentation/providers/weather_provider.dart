import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/weather_remote_data_source.dart';
import '../../data/models/current_weather_model.dart';
import '../../data/models/forecast_item_model.dart';
import '../../data/models/daily_forecast_model.dart';
import '../../data/repositories/weather_repository_impl.dart';

class WeatherState {
  final bool isLoading;
  final CurrentWeatherModel? current;
  final List<ForecastItem>? forecast;
  final List<DailyForecast>? daily;
  final String? error;

  WeatherState({
    required this.isLoading,
    this.current,
    this.forecast,
    this.daily,
    this.error,
  });

  factory WeatherState.initial() => WeatherState(isLoading: false);
}

class WeatherNotifier extends StateNotifier<WeatherState> {
  final WeatherRepositoryImpl repo;

  WeatherNotifier(this.repo) : super(WeatherState.initial());

  Future<void> loadWeather(double lat, double lon) async {
    try {
      state = WeatherState(isLoading: true);

      final current = await repo.getCurrent(lat, lon);
      final forecast = await repo.getForecast(lat, lon);
      final daily = repo.getDaily(forecast);

      state = WeatherState(
        isLoading: false,
        current: current,
        forecast: forecast,
        daily: daily,
      );
    } catch (e) {
      state = WeatherState(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadWeatherByCity(String city) async {
    try {
      state = WeatherState(isLoading: true);

      final geo = await repo.remote.dio.get(
        "geo/1.0/direct",
        queryParameters: {"q": city, "limit": 1},
      );

      if (geo.data.isEmpty) throw Exception("City not found");

      final lat = geo.data[0]["lat"];
      final lon = geo.data[0]["lon"];

      await loadWeather(lat, lon);
    } catch (e) {
      state = WeatherState(isLoading: false, error: e.toString());
    }
  }
}

final weatherDataSourceProvider = Provider((ref) => WeatherRemoteDataSource());

final weatherRepositoryProvider = Provider(
      (ref) => WeatherRepositoryImpl(ref.watch(weatherDataSourceProvider)),
);

final weatherProvider =
StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  return WeatherNotifier(ref.watch(weatherRepositoryProvider));
});



