import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../models/current_weather_model.dart';
import '../models/forecast_item_model.dart';
import '../models/daily_forecast_model.dart';

class WeatherRemoteDataSource {
  final Dio dio = ApiClient.dio;

  Future<CurrentWeatherModel> fetchCurrentWeather(double lat, double lon) async {
    final res = await dio.get(
      "data/2.5/weather",
      queryParameters: {"lat": lat, "lon": lon},
    );
    return CurrentWeatherModel.fromJson(res.data);
  }

  Future<List<ForecastItem>> fetchForecast(double lat, double lon) async {
    final res = await dio.get(
      "data/2.5/forecast",
      queryParameters: {"lat": lat, "lon": lon},
    );

    return (res.data["list"] as List)
        .map((item) => ForecastItem.fromJson(item))
        .toList();
  }

  List<DailyForecast> generateDailyForecast(List<ForecastItem> items) {
    final Map<String, List<ForecastItem>> grouped = {};

    for (final item in items) {
      final key = "${item.dateTime.year}-${item.dateTime.month}-${item.dateTime.day}";
      grouped.putIfAbsent(key, () => []).add(item);
    }

    final List<DailyForecast> daily = [];

    grouped.forEach((day, list) {
      final temps = list.map((e) => e.temp).toList();
      final min = temps.reduce((a, b) => a < b ? a : b);
      final max = temps.reduce((a, b) => a > b ? a : b);
      final icon = list[list.length ~/ 2].icon;

      daily.add(DailyForecast(
        day: day,
        minTemp: min,
        maxTemp: max,
        icon: icon,
      ));
    });

    daily.sort((a, b) => a.day.compareTo(b.day));

    return daily.take(5).toList();
  }
}



