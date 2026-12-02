import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:gastronome/models/recipe.dart';

class CountryInfo {
  final String name;
  final String flag;
  final String assetPath;

  const CountryInfo({
    required this.name,
    required this.flag,
    required this.assetPath,
  });
}

class RecipeRepository {
  RecipeRepository._();

  static final RecipeRepository instance = RecipeRepository._();

  static const List<CountryInfo> countries = [
    CountryInfo(name: 'Morocco', flag: '🇲🇦', assetPath: 'assets/recipes/morocco.json'),
    CountryInfo(name: 'France', flag: '🇫🇷', assetPath: 'assets/recipes/france.json'),
    CountryInfo(name: 'Italy', flag: '🇮🇹', assetPath: 'assets/recipes/italy.json'),
    CountryInfo(name: 'Japan', flag: '🇯🇵', assetPath: 'assets/recipes/japan.json'),
    CountryInfo(name: 'USA', flag: '🇺🇸', assetPath: 'assets/recipes/usa.json'),
    CountryInfo(name: 'Spain', flag: '🇪🇸', assetPath: 'assets/recipes/spain.json'),
    CountryInfo(name: 'Turkey', flag: '🇹🇷', assetPath: 'assets/recipes/turkey.json'),
    CountryInfo(name: 'India', flag: '🇮🇳', assetPath: 'assets/recipes/india.json'),
    CountryInfo(name: 'Lebanon', flag: '🇱🇧', assetPath: 'assets/recipes/lebanon.json'),
    CountryInfo(name: 'Mexico', flag: '🇲🇽', assetPath: 'assets/recipes/mexico.json'),
    CountryInfo(name: 'China', flag: '🇨🇳', assetPath: 'assets/recipes/china.json'),
    CountryInfo(name: 'Canada', flag: '🇨🇦', assetPath: 'assets/recipes/canada.json'),
    CountryInfo(name: 'Portugal', flag: '🇵🇹', assetPath: 'assets/recipes/portugal.json'),
    CountryInfo(name: 'England', flag: '🇬🇧', assetPath: 'assets/recipes/england.json'),
  ];

  static const List<String> categories = [
    'Pastries',
    'Traditional Meals',
    'Salty Dishes',
    'Spicy Dishes',
    'Sweet Dishes',
  ];

  final List<Recipe> _allRecipes = [];
  bool _initialized = false;

  bool get isInitialized => _initialized;

  List<Recipe> get allRecipes => List.unmodifiable(_allRecipes);

  /// Loads all country JSON files from assets into memory.
  /// Safe to call multiple times (no-op once initialized).
  Future<void> init() async {
    if (_initialized) return;

    final loadedLists = await Future.wait(
      countries.map(_loadCountryFile),
    );

    _allRecipes
      ..clear()
      ..addAll(loadedLists.expand((list) => list));
    _initialized = true;
  }

  Future<List<Recipe>> _loadCountryFile(CountryInfo countryInfo) async {
    final jsonString = await rootBundle.loadString(countryInfo.assetPath);
    final data = json.decode(jsonString) as Map<String, dynamic>;
    final countryName = (data['country'] as String?) ?? countryInfo.name;
    final rawList = (data['recipes'] as List<dynamic>?) ?? const [];

    return rawList
        .map((item) => Recipe.fromJson(
              item as Map<String, dynamic>,
              country: countryName,
            ))
        .toList();
  }

  List<Recipe> getRecipes(String countryName, String categoryName) {
    return _allRecipes
        .where((r) => r.country == countryName && r.category == categoryName)
        .toList();
  }

  int getCount(String countryName, String categoryName) {
    return _allRecipes
        .where((r) => r.country == countryName && r.category == categoryName)
        .length;
  }

  List<Recipe> search(String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return const [];

    return _allRecipes.where((r) {
      return r.name.toLowerCase().contains(trimmed) ||
          r.country.toLowerCase().contains(trimmed) ||
          r.desc.toLowerCase().contains(trimmed);
    }).toList();
  }
}
