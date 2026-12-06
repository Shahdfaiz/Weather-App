import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/selected_city_provider.dart';
import 'package:weather_app/providers/weather_repo_provider.dart';

final weatherProvider = FutureProvider<Weather>((ref) async {
  final city = ref.watch(selectedCityProvider);
  final weatherRepo = ref.watch(weatherRepoProvider);
  return weatherRepo.getWeather(city.latitude, city.longitude);
});
