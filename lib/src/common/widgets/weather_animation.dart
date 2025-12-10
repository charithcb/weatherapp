import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class WeatherAnimation extends StatefulWidget {
  final String icon; // OpenWeather icon code (01d, 02n, etc.)

  const WeatherAnimation({super.key, required this.icon});

  @override
  State<WeatherAnimation> createState() => _WeatherAnimationState();
}

class _WeatherAnimationState extends State<WeatherAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _scale = Tween<double>(begin: 0.9, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _opacity = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  IconData _getWeatherIcon(String code) {
    if (code.startsWith("01")) return CupertinoIcons.sun_max_fill; // clear
    if (code.startsWith("02")) return CupertinoIcons.cloud_sun_fill;
    if (code.startsWith("03") || code.startsWith("04")) {
      return CupertinoIcons.cloud_fill;
    }
    if (code.startsWith("09") || code.startsWith("10")) {
      return CupertinoIcons.cloud_rain_fill;
    }
    if (code.startsWith("11")) return CupertinoIcons.cloud_bolt_fill;
    if (code.startsWith("13")) return CupertinoIcons.snow;
    if (code.startsWith("50")) return CupertinoIcons.cloud_fog_fill;

    return CupertinoIcons.cloud_fill;
  }

  @override
  Widget build(BuildContext context) {
    final icon = _getWeatherIcon(widget.icon);

    return ScaleTransition(
      scale: _scale,
      child: FadeTransition(
        opacity: _opacity,
        child: Icon(
          icon,
          size: 140,
          color: Colors.white.withOpacity(0.95),
        ),
      ),
    );
  }
}


