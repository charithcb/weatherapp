import '../../data/models/current_weather_model.dart';
import '../../data/models/forecast_item_model.dart';
import '../../data/models/daily_forecast_model.dart';

abstract class WeatherRepository {
  Future<CurrentWeatherModel> getCurrent(double lat, double lon);
  Future<List<ForecastItem>> getForecast(double lat, double lon);
  List<DailyForecast> getDaily(List<ForecastItem> forecast);
}


