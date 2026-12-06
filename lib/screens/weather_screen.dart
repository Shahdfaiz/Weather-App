import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/city_provider.dart';
import 'package:weather_app/providers/selected_city_provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider);
    final selectedCity = ref.watch(selectedCityProvider);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF64B5F6),
                  Color(0xFF1976D2),
                  Color(0xFF0D47A1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 10,
            child: Image.asset("lib/assets/cloud.png", width: 400)
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .moveX(
                  begin: -100,
                  end: 50,
                  duration: const Duration(seconds: 7),
                ),
          ),
          Positioned(
            top: 200,
            right: 10,
            child: Image.asset("lib/assets/cloud.png", width: 300)
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .moveX(
                  begin: 30,
                  end: -20,
                  duration: const Duration(seconds: 7),
                ),
          ),
          Positioned(
            bottom: 100,
            left: 30,
            child: Image.asset("lib/assets/cloud.png", width: 180)
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .moveX(
                  begin: -15,
                  end: 35,
                  duration: const Duration(seconds: 7),
                ),
          ),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Welcome to Weather App",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 15),
                  DropdownButton<City>(
                    value: selectedCity,
                    dropdownColor: Colors.white,
                    style: const TextStyle(color: Colors.grey, fontSize: 20),
                    items: cities.map((city) {
                      return DropdownMenuItem<City>(
                        value: city,
                        child: Text(city.name),
                      );
                    }).toList(),
                    onChanged: (city) {
                      if (city != null) {
                        ref
                            .read(selectedCityProvider.notifier)
                            .selectCity(city);
                      }
                    },
                  ),
                  const SizedBox(height: 15,),
                  Text(
                    selectedCity.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  weather.when(
                    data: (weather) {
                      IconData weatherIcon;
                      String weatherText;
                      if (weather.temperature >= 30) {
                        weatherIcon = Icons.wb_sunny_rounded;
                        weatherText = "Hot";
                      } else if (weather.temperature >= 15) {
                        weatherIcon = Icons.wb_cloudy_outlined;
                        weatherText = "Mild";
                      } else {
                        weatherIcon = Icons.ac_unit_rounded;
                        weatherText = "Cold and maybe Rainy";
                      }
                      return Card(
                        color: Colors.white,
                        elevation: 8,
                        margin: const EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              Icon(
                                weatherIcon,
                                size: 30,
                                color: Color(0xFF0D47A1),
                              ),
                              Text(
                                weatherText,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0D47A1),
                                ),
                              ),
                              SizedBox(height: 10,),
                              Text(
                                "Temperature is: ${weather.temperature}°C.",
                                style: const TextStyle(
                                  color: Color(0xFF0D47A1),
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                "Wind Speed is: ${weather.windSpeed}km/h.",
                                style: const TextStyle(
                                  color: Color(0xFF0D47A1),
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 15),
                              ElevatedButton(
                                onPressed: () {
                                  ref.invalidate(weatherProvider);
                                },
                                child: const Text("Refresh",
                                    style: TextStyle(
                                    color: Color(0xFF0D47A1),))
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    error: (err, _) => Column(
                      children: [
                        const Icon(
                          Icons.wifi_off_outlined,
                          color: Color(0xFF0D47A1),
                          size: 30,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "No internet connection!",
                          style: const TextStyle(
                            color: Color(0xFF0D47A1),
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: () {
                            ref.invalidate(weatherProvider);
                          },
                          child: const Text("Try Again",
                            style: TextStyle(
                              color: Color(0xFF0D47A1),)),
                        ),
                      ],
                    ),
                    loading: () => const CircularProgressIndicator(
                      color: Colors.blue,
                      strokeWidth: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
