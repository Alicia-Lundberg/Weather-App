import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/weather_data.dart';

import '../about_page.dart';

class LocationWidget extends StatefulWidget {
  final WeatherData weatherData;

  const LocationWidget({super.key, required this.weatherData});

  @override
  // ignore: library_private_types_in_public_api
  _LocationWidgetState createState() => _LocationWidgetState();
}

class _LocationWidgetState extends State<LocationWidget> {
  bool isTextFieldVisible = false;

  void toggleTextFieldVisibility() {
    if (kDebugMode) {
      print('Button pressed');
      setState(() {
        isTextFieldVisible = !isTextFieldVisible;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      margin: const EdgeInsets.only(top: 50, left: 40, right: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  side: const BorderSide(color: Colors.white, width: 1),
                ),
                onPressed: toggleTextFieldVisibility,
                child: const Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 25.0,
                ),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  side: const BorderSide(color: Colors.white, width: 1),
                ),
                onPressed: () {
                  if (kDebugMode) {
                    print('Button pressed');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AboutPage()),
                    );
                  }
                },
                child: const Icon(
                  Icons.info,
                  color: Colors.white,
                  size: 24.0,
                ),
              ),
            ],
          ),
          if (isTextFieldVisible)
            const SizedBox(
              height: 30,
              child: TextField(
                textAlignVertical: TextAlignVertical.bottom,
                style: TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  hintText: 'Search for a city (sorry not implemented yet)',
                ),
              ),
            ),
          Text(
            widget.weatherData.cityName,
            style: const TextStyle(
              fontSize: 30,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
