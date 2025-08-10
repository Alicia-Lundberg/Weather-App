import 'package:weather_app/weather_data.dart';

class ForecastData {
  final List<Daily> forecastList;

  ForecastData({required this.forecastList});

  factory ForecastData.fromJson(Map<String, dynamic> json) {
    final list = (json['list'] as List<dynamic>)
        .map((item) => Daily.fromJson(item))
        .toList();
    return ForecastData(forecastList: list);
  }
}
