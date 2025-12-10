import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../weather/presentation/providers/weather_provider.dart';
import '../providers/favorites_provider.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Favorites",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          "No favorite cities yet",
          style: TextStyle(fontSize: 14),
        ),
      )
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final city = favorites[index];

          return Dismissible(
            key: ValueKey(city.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              color: Colors.red,
              child: const Icon(CupertinoIcons.delete_solid,
                  color: Colors.white),
            ),
            onDismissed: (_) {
              ref
                  .read(favoritesProvider.notifier)
                  .removeFavorite(city.id!);
            },
            child: ListTile(
              leading: const Icon(CupertinoIcons.heart_fill,
                  color: Colors.red),
              title: Text(city.city),
              trailing:
              const Icon(CupertinoIcons.right_chevron, size: 20),
              onTap: () async {
                // Load weather for this city
                await ref
                    .read(weatherProvider.notifier)
                    .loadWeatherByCity(city.city);

                // Return to HomeScreen
                Navigator.pop(context);
              },
            ),
          );
        },
      ),
    );
  }
}

