class Weather {
  final double temperature;
  final double windSpeed;

  const Weather({required this.temperature, required this.windSpeed});
  factory Weather.fromJson(Map<String, dynamic> json) {
    final temp = (json["current"]["temperature_2m"] as num).toDouble();
    final wind = (json["current"]["wind_speed_10m"] as num).toDouble();
    return Weather(temperature: temp, windSpeed: wind);
  }
}
