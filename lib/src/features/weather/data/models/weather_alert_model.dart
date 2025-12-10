class WeatherAlertModel {
  final String event;
  final String description;
  final int start;
  final int end;
  final List<String> tags;

  WeatherAlertModel({
    required this.event,
    required this.description,
    required this.start,
    required this.end,
    required this.tags,
  });

  factory WeatherAlertModel.fromJson(Map<String, dynamic> json) {
    return WeatherAlertModel(
      event: json["event"] ?? "",
      description: json["description"] ?? "",
      start: json["start"] ?? 0,
      end: json["end"] ?? 0,
      tags: List<String>.from(json["tags"] ?? []),
    );
  }
}
