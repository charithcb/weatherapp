class ForecastItem {
  final DateTime dateTime;
  final double temp;
  final String icon;
  final String description;

  ForecastItem({
    required this.dateTime,
    required this.temp,
    required this.icon,
    required this.description,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dateTime: DateTime.parse(json["dt_txt"]),
      temp: (json["main"]["temp"] ?? 0).toDouble(),
      icon: json["weather"][0]["icon"],
      description: json["weather"][0]["description"],
    );
  }
}

