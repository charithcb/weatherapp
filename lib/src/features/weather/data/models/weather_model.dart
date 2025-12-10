class WeatherModel {
  final double temperature;
  final String description;
  final String icon;
  final double feelsLike;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final int sunrise;
  final int sunset;

  WeatherModel({
    required this.temperature,
    required this.description,
    required this.icon,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temperature: json["temp"]?.toDouble() ?? 0,
      feelsLike: json["feels_like"]?.toDouble() ?? 0,
      humidity: json["humidity"] ?? 0,
      pressure: json["pressure"] ?? 0,
      windSpeed: json["wind_speed"]?.toDouble() ?? 0,
      sunrise: json["sunrise"] ?? 0,
      sunset: json["sunset"] ?? 0,
      description: (json["weather"]?[0]["description"] ?? "").toString(),
      icon: (json["weather"]?[0]["icon"] ?? "").toString(),
    );
  }
}
