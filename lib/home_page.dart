// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather_app/weather_data.dart';
import 'package:weather_app/widgets/current_weather_widget.dart';
import 'package:weather_app/widgets/extra_weather_info.dart';
import 'package:weather_app/widgets/location_widget.dart';
import 'forecast_data.dart';
import 'widgets/forecast_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double lat = 0.0;
  double long = 0.0;
  WeatherData? currentWeatherData;
  ForecastData? forecastData;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 66, 202, 188),
              Color.fromARGB(255, 29, 140, 150),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            FutureBuilder<WeatherData>(
              future: getCurrentWeather(lat, long),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasData) {
                  return LocationWidget(weatherData: snapshot.data!);
                } else {
                  return const Text('No data available');
                }
              },
            ),
            Text(DateFormat.MMMMEEEEd().format(DateTime.now()),
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                )),
            FutureBuilder<WeatherData>(
              future: getCurrentWeather(lat, long),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasData) {
                  return currentWeather(snapshot.data!);
                } else {
                  return const Text('No data available');
                }
              },
            ),
            FutureBuilder<WeatherData>(
              future: getCurrentWeather(lat, long),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasData) {
                  return extraWeatherInfo(snapshot.data!);
                } else {
                  return const Text('No data available');
                }
              },
            ),
            FutureBuilder<ForecastData>(
              future: getForecast(lat, long),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasData) {
                  return forecast(snapshot.data!.forecastList);
                } else {
                  return const Text('No data available');
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception(
            'Location permissions are perma  nently denied, we cannot request permissions.');
      }
    }
    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      lat = position.latitude;
      long = position.longitude;
    });
    getCurrentWeather(lat, long);
    getForecast(lat, long);
    return position;
  }

  Future<WeatherData> getCurrentWeather(double lat, double long) async {
    String apiKey = '81f0a410924590baa3f7689671e64b6e';

    var url =
        'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$long&limit=1&appid=$apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return WeatherData.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Failed to load weather data');
    }
  }

  Future<ForecastData> getForecast(double lat, double long) async {
    String apiKey = '81f0a410924590baa3f7689671e64b6e';
    var foreCastUrl =
        'https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$long&cnt=20&appid=$apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(foreCastUrl));
      if (response.statusCode == 200) {
        return ForecastData.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Failed to load weather data');
    }
  }
}
