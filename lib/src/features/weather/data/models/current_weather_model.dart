import 'package:flutter/material.dart';

class CurrentWeatherModel {
  final double temp;
  final String description;
  final String icon;
  final double feelsLike;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final String cityName;

  CurrentWeatherModel({
    required this.temp,
    required this.description,
    required this.icon,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.cityName,
  });

  factory CurrentWeatherModel.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherModel(
      temp: (json['main']['temp'] ?? 0).toDouble(),
      feelsLike: (json['main']['feels_like'] ?? 0).toDouble(),
      humidity: json['main']['humidity'] ?? 0,
      pressure: json['main']['pressure'] ?? 0,
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
      description: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
      cityName: json['name'] ?? "",
    );
  }
}

