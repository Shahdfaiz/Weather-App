import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/city_provider.dart';

final selectedCityProvider = NotifierProvider<CityNotifier, City>(
  CityNotifier.new,
);
