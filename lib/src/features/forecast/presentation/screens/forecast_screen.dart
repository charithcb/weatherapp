import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../weather/presentation/providers/weather_provider.dart';
import '../../../weather/data/models/daily_forecast_model.dart';

class ForecastScreen extends ConsumerStatefulWidget {
  const ForecastScreen({super.key});

  @override
  ConsumerState<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends ConsumerState<ForecastScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherProvider);

    if (weatherState.daily == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final daily = weatherState.daily!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("5-Day Forecast"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildDateSelector(daily),
            const SizedBox(height: 20),
            _buildChart(daily),
            const SizedBox(height: 20),
            _buildDetailsCard(daily[selectedIndex]),
          ],
        ),
      ),
    );
  }


  Widget _buildDateSelector(List<DailyForecast> daily) {
    return SizedBox(
      height: 70,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: daily.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final date = DateTime.parse(daily[index].day);
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _weekday(date),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${date.day}/${date.month}",
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildChart(List<DailyForecast> daily) {
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withOpacity(0.15),
              ),
              spots: [
                for (int i = 0; i < daily.length; i++)
                  FlSpot(i.toDouble(), daily[i].maxTemp),
              ],
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildDetailsCard(DailyForecast day) {
    final date = DateTime.parse(day.day);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(18),
      ),
      width: double.infinity,
      child: Column(
        children: [
          Text(
            "${_weekday(date)}, ${date.day}/${date.month}/${date.year}",
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _tempTile("Min", day.minTemp),
              _tempTile("Max", day.maxTemp),
            ],
          ),

          const SizedBox(height: 16),
          Icon(_mapIcon(day.icon), size: 50),
          const SizedBox(height: 8),
          Text(_weatherLabel(day.icon)),
        ],
      ),
    );
  }

  Widget _tempTile(String label, double value) {
    return Column(
      children: [
        Text(label),
        const SizedBox(height: 6),
        Text(
          "${value.round()}°",
          style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  String _weekday(DateTime date) {
    const names = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return names[date.weekday - 1];
  }

  IconData _mapIcon(String icon) {
    if (icon.startsWith("01")) return CupertinoIcons.sun_max_fill;
    if (icon.startsWith("02")) return CupertinoIcons.cloud_sun_fill;
    if (icon.startsWith("03") || icon.startsWith("04"))
      return CupertinoIcons.cloud_fill;
    if (icon.startsWith("09") || icon.startsWith("10"))
      return CupertinoIcons.cloud_rain_fill;
    if (icon.startsWith("11")) return CupertinoIcons.cloud_bolt_fill;
    if (icon.startsWith("13")) return CupertinoIcons.snow;
    return CupertinoIcons.cloud_fill;
  }

  String _weatherLabel(String icon) {
    if (icon.startsWith("01")) return "Clear";
    if (icon.startsWith("02")) return "Partly Cloudy";
    if (icon.startsWith("03") || icon.startsWith("04")) return "Cloudy";
    if (icon.startsWith("09") || icon.startsWith("10")) return "Rain";
    if (icon.startsWith("11")) return "Thunderstorm";
    if (icon.startsWith("13")) return "Snow";
    return "Cloudy";
  }
}



