import '../datasources/weather_remote_data_source.dart';
import '../models/current_weather_model.dart';
import '../models/daily_forecast_model.dart';
import '../models/forecast_item_model.dart';
import '../../domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remote;

  WeatherRepositoryImpl(this.remote);

  @override
  Future<CurrentWeatherModel> getCurrent(double lat, double lon) {
    return remote.fetchCurrentWeather(lat, lon);
  }

  @override
  Future<List<ForecastItem>> getForecast(double lat, double lon) {
    return remote.fetchForecast(lat, lon);
  }

  @override
  List<DailyForecast> getDaily(List<ForecastItem> items) {
    return remote.generateDailyForecast(items);
  }
}



