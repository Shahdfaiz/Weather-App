import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/providers/dio_provider.dart';

import '../repo/weather_repo.dart';

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepo(dio: dio);
});
