import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/search_provider.dart';
import '../../../weather/presentation/providers/weather_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<String> regions = [
    "All",
    "Asia",
    "Europe",
    "America",
    "Africa",
    "Oceania",
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Search Cities")),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildRegionFilter(state.selectedRegion),
          Expanded(child: _buildResults(state)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          ref.read(searchProvider.notifier).searchOnline(value);
        },
        decoration: InputDecoration(
          hintText: "Search any city...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildRegionFilter(String selected) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: regions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final region = regions[index];
          final active = region == selected;

          return GestureDetector(
            onTap: () {
              ref.read(searchProvider.notifier).changeRegion(region);
            },
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: active ? Colors.blue : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                region,
                style: TextStyle(
                    color: active ? Colors.white : Colors.black87),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResults(SearchState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.results.isEmpty) {
      return const Center(child: Text("No results"));
    }

    return ListView.builder(
      itemCount: state.results.length,
      itemBuilder: (context, index) {
        final city = state.results[index];

        return ListTile(
          title: Text("${city.name}, ${city.country}"),
          subtitle: Text("Lat: ${city.lat}, Lon: ${city.lon}"),
          onTap: () async {
            await ref
                .read(weatherProvider.notifier)
                .loadWeather(city.lat, city.lon);

            Navigator.pop(context);
          },
        );
      },
    );
  }
}



