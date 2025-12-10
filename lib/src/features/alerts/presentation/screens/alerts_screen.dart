import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../weather/presentation/providers/weather_provider.dart';
import '../../../weather/data/models/daily_forecast_model.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weatherProvider);

    if (state.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.daily == null || state.current == null) {
      return const Scaffold(
        body: Center(child: Text("No weather data available")),
      );
    }

    final alerts = _generateAlerts(state.daily!, state.current!);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Weather Alerts",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: alerts.isEmpty
          ? _buildNoAlerts(context)
          : _buildAlertList(context, alerts),
    );
  }


  // Simulated alerts

  List<AlertItem> _generateAlerts(
      List<DailyForecast> daily, dynamic current) {
    final List<AlertItem> alerts = [];

    // 1. Heat alert
    if (current.temp > 35) {
      alerts.add(AlertItem(
        title: "Extreme Heat Warning",
        description:
        "Temperature is above 35°C. Stay hydrated and avoid direct sunlight.",
        icon: CupertinoIcons.sun_max_fill,
        color: Colors.orange,
      ));
    }

    // 2. Cold alert
    if (current.temp < 5) {
      alerts.add(AlertItem(
        title: "Cold Weather Alert",
        description:
        "Temperature is below 5°C. Wear warm clothing and stay indoors if possible.",
        icon: CupertinoIcons.snow,
        color: Colors.blue,
      ));
    }

    // 3. Wind alert
    if (current.windSpeed > 10) {
      alerts.add(AlertItem(
        title: "High Wind Warning",
        description:
        "Strong winds detected. Be cautious when outdoors.",
        icon: CupertinoIcons.wind,
        color: Colors.indigo,
      ));
    }

    // 4. Rain / Storm alert (based on icons)
    for (var day in daily) {
      if (day.icon.startsWith("09") ||
          day.icon.startsWith("10")) {
        alerts.add(AlertItem(
          title: "Rainfall Expected",
          description:
          "Significant rainfall predicted. Carry an umbrella and plan accordingly.",
          icon: CupertinoIcons.cloud_rain_fill,
          color: Colors.blueGrey,
        ));
        break;
      }

      if (day.icon.startsWith("11")) {
        alerts.add(AlertItem(
          title: "Thunderstorm Warning",
          description:
          "Storm conditions predicted. Avoid open areas and stay indoors.",
          icon: CupertinoIcons.cloud_bolt_fill,
          color: Colors.red,
        ));
        break;
      }
    }

    // 5. Fog alert
    if (current.description.toLowerCase().contains("fog")) {
      alerts.add(AlertItem(
        title: "Fog Alert",
        description:
        "Low visibility detected. Drive carefully and avoid high-speed travel.",
        icon: CupertinoIcons.cloud_fog_fill,
        color: Colors.grey,
      ));
    }

    return alerts;
  }

  Widget _buildNoAlerts(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.bell_slash,
            size: 60,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            "No active weather alerts",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertList(BuildContext context, List<AlertItem> alerts) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: alerts.length,
      itemBuilder: (context, index) {
        final alert = alerts[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: alert.color.withOpacity(0.13),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: alert.color.withOpacity(0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(alert.icon, color: alert.color, size: 26),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      alert.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: alert.color,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                alert.description,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        );
      },
    );
  }
}


class AlertItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  AlertItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}


