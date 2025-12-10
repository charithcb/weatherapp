class CityModel {
  final String name;
  final String country;
  final double lat;
  final double lon;

  CityModel({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json["name"] ?? "",
      country: json["country"] ?? "",
      lat: (json["lat"] ?? 0).toDouble(),
      lon: (json["lon"] ?? 0).toDouble(),
    );
  }
}
