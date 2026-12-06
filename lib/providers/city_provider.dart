import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/city.dart';

class CityNotifier extends Notifier<City> {
  @override
  City build() {
    return cities.first;
  }

  void selectCity(City city) {
    state = city;
  }
}

final List<City> cities = [
  City(name: "Cairo", latitude: 30.04, longitude: 31.24),
  City(name: "Amman", latitude: 31.95, longitude: 35.93),
  City(name: "Riyadh", latitude: 24.71, longitude: 46.68),
  City(name: "Dubai", latitude: 25.20, longitude: 55.27),
  City(name: "London", latitude: 51.51, longitude: -0.13),
];
