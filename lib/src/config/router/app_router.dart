import 'package:flutter/material.dart';
import '../../features/weather/presentation/screens/home_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/forecast/presentation/screens/forecast_screen.dart';
import '../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../features/alerts/presentation/screens/alerts_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case '/search':
        return MaterialPageRoute(builder: (_) => const SearchScreen());

      case '/forecast':
        return MaterialPageRoute(builder: (_) => const ForecastScreen());

      case '/favorites':
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());

      case '/alerts':
        return MaterialPageRoute(builder: (_) => const AlertsScreen());

      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("Route not found")),
          ),
        );
    }
  }
}
