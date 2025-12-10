import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../data/city_model.dart';

class SearchState {
  final bool isLoading;
  final List<CityModel> results;
  final String selectedRegion;

  SearchState({
    required this.isLoading,
    required this.results,
    required this.selectedRegion,
  });

  factory SearchState.initial() => SearchState(
    isLoading: false,
    results: [],
    selectedRegion: "All",
  );

  SearchState copyWith({
    bool? isLoading,
    List<CityModel>? results,
    String? selectedRegion,
  }) {
    return SearchState(
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      selectedRegion: selectedRegion ?? this.selectedRegion,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(SearchState.initial());


  final Map<String, String> regionMap = {
    "US": "America",
    "CA": "America",
    "BR": "America",
    "AR": "America",
    "MX": "America",

    "IN": "Asia",
    "JP": "Asia",
    "CN": "Asia",
    "LK": "Asia",
    "PH": "Asia",

    "GB": "Europe",
    "FR": "Europe",
    "DE": "Europe",
    "IT": "Europe",
    "ES": "Europe",

    "ZA": "Africa",
    "NG": "Africa",
    "EG": "Africa",

    "AU": "Oceania",
    "NZ": "Oceania",
  };

  Future<void> searchOnline(String query) async {
    if (query.isEmpty) return;

    state = state.copyWith(isLoading: true);

    try {
      final res = await ApiClient.dio.get(
        "geo/1.0/direct",
        queryParameters: {"q": query, "limit": 10},
      );

      final cities = (res.data as List)
          .map((item) => CityModel.fromJson(item))
          .toList();

      state = state.copyWith(
        isLoading: false,
        results: _filterByRegion(cities),
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  void changeRegion(String region) {
    state = state.copyWith(
      selectedRegion: region,
      results: _filterByRegion(state.results),
    );
  }

  List<CityModel> _filterByRegion(List<CityModel> list) {
    if (state.selectedRegion == "All") return list;

    return list.where((city) {
      final region = regionMap[city.country];
      return region == state.selectedRegion;
    }).toList();
  }
}

final searchProvider =
StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier();
});


