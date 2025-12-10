import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../common/widgets/weather_animation.dart';


import '../providers/weather_provider.dart';
import '../../../favorites/presentation/providers/favorites_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _loadInitialWeather();
  }

  Future<void> _loadInitialWeather() async {
    await _loadWeatherFromLocation();
  }

  Future<void> _loadWeatherFromLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) return;
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      await ref.read(weatherProvider.notifier).loadWeather(
        pos.latitude,
        pos.longitude,
      );
    } catch (_) {}
  }

  Future<void> _onRefresh() async => _loadWeatherFromLocation();

  @override
  Widget build(BuildContext context) {
    final weather = ref.watch(weatherProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context, weather),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? const [Color(0xFF0A0A0A), Color(0xFF1C1C1E)]
                : const [Color(0xFF0A84FF), Color(0xFF5AC8FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            edgeOffset: 80,
            child: _buildBody(context, weather),
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context, WeatherState weather) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        weather.current?.cityName.isNotEmpty == true
            ? weather.current!.cityName
            : "My Location",
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      actions: [
        IconButton(
          icon: const Icon(CupertinoIcons.search),
          onPressed: () => Navigator.pushNamed(context, '/search'),
        ),
        IconButton(
          icon: const Icon(CupertinoIcons.gear),
          onPressed: () => Navigator.pushNamed(context, '/settings'),
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context, WeatherState state) {
    if (state.isLoading && state.current == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null) {
      return _buildError(context, state.error!);
    }

    if (state.current == null || state.daily == null) {
      return const Center(child: Text("No weather data", style: TextStyle(color: Colors.white)));
    }

    return _buildContent(context, state);
  }

  Widget _buildError(BuildContext context, String error) {
    return Center(
      child: Text(
        "Failed to load weather:\n$error",
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }


  Widget _buildContent(BuildContext context, WeatherState state) {
    final current = state.current!;
    final daily = state.daily!;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        const SizedBox(height: 20),

        // City + Favorite Button
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              current.cityName.isNotEmpty ? current.cityName : "My Location",
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                ref
                    .read(favoritesProvider.notifier)
                    .addFavorite(current.cityName);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${current.cityName} added to favorites"),
                  ),
                );
              },
              child: const Icon(
                CupertinoIcons.heart,
                color: Colors.white,
              ),
            ),
          ],
        ),
        WeatherAnimation(icon: current.icon),

        const SizedBox(height: 20),

        // Big Temperature
        Column(
          children: [
            Text(
              _capitalize(current.description),
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "${current.temp.round()}°",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Feels like ${current.feelsLike.round()}°",
              style: TextStyle(color: Colors.white.withOpacity(0.9)),
            ),
            const SizedBox(height: 10),
            Text(
              "H: ${_maxTemp(daily).round()}°  L: ${_minTemp(daily).round()}°",
              style: TextStyle(color: Colors.white.withOpacity(0.9)),
            ),
          ],
        ),

        const SizedBox(height: 30),

        _buildQuickActions(context),

        const SizedBox(height: 30),

        // Forecast Section
        Text(
          "5-Day Forecast",
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),

        const SizedBox(height: 10),
        _buildDailyForecast(context, daily),

        const SizedBox(height: 30),

        // Details
        _buildDetailsCard(current),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _quickAction(context, CupertinoIcons.calendar, "Forecast", "/forecast"),
        _quickAction(context, CupertinoIcons.star, "Favorites", "/favorites"),
        _quickAction(context, CupertinoIcons.bell, "Alerts", "/alerts"),
      ],
    );
  }

  Widget _quickAction(
      BuildContext context, IconData icon, String label, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(30)),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: TextStyle(color: Colors.white.withOpacity(0.9))),
        ],
      ),
    );
  }

  Widget _buildDailyForecast(BuildContext context, List daily) {
    return SizedBox(
      height: 130,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: daily.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final day = daily[index];
          final date = DateTime.parse(day.day);

          return Container(
            width: 90,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Text(
                  _weekday(date),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Icon(_mapIcon(day.icon), color: Colors.white, size: 28),
                const SizedBox(height: 6),
                Text(
                  "${day.maxTemp.round()}° / ${day.minTemp.round()}°",
                  style: TextStyle(color: Colors.white.withOpacity(0.9)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailsCard(dynamic current) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          _detailRow("Humidity", "${current.humidity}%", CupertinoIcons.drop),
          const SizedBox(height: 12),
          _detailRow("Wind", "${current.windSpeed} m/s", CupertinoIcons.wind),
          const SizedBox(height: 12),
          _detailRow("Pressure", "${current.pressure} hPa",
              CupertinoIcons.gauge),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: Colors.white)),
        const Spacer(),
        Text(value,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  String _weekday(DateTime date) {
    const names = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return names[date.weekday - 1];
  }

  double _minTemp(List<dynamic> daily) =>
      daily.map((d) => d.minTemp).reduce((a, b) => a < b ? a : b);

  double _maxTemp(List<dynamic> daily) =>
      daily.map((d) => d.maxTemp).reduce((a, b) => a > b ? a : b);

  IconData _mapIcon(String code) {
    if (code.startsWith("01")) return CupertinoIcons.sun_max_fill;
    if (code.startsWith("02")) return CupertinoIcons.cloud_sun_fill;
    if (code.startsWith("03") || code.startsWith("04"))
      return CupertinoIcons.cloud_fill;
    if (code.startsWith("09") || code.startsWith("10"))
      return CupertinoIcons.cloud_rain_fill;
    if (code.startsWith("11")) return CupertinoIcons.cloud_bolt_fill;
    if (code.startsWith("13")) return CupertinoIcons.snow;
    return CupertinoIcons.cloud_fill;
  }
}




