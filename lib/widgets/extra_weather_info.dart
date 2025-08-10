import 'package:flutter/material.dart';

import '../weather_data.dart';

Widget extraWeatherInfo(WeatherData weatherData) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 75,
            width: 75,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 8, 46, 60).withOpacity(0.2),
                borderRadius: BorderRadius.circular(15)),
            child: Image.asset("images/icons/wind.png"),
          ),
          Container(
            height: 75,
            width: 75,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(right: 50, left: 50),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 8, 46, 60).withOpacity(0.2),
                borderRadius: BorderRadius.circular(15)),
            child: Image.asset("images/icons/humidity.png"),
          ),
          Container(
            height: 75,
            width: 75,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 8, 46, 60).withOpacity(0.2),
                borderRadius: BorderRadius.circular(15)),
            child: Image.asset("images/icons/clouds.png"),
          ),
        ],
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(children: [
            Text('${weatherData.windSpeed.round()}km/h',
                style: const TextStyle(color: Colors.white, fontSize: 20)),
            const Text('Wind',
                style: TextStyle(color: Colors.white, fontSize: 15)),
          ]),
          Column(children: [
            Text(
              '${weatherData.humidity}%',
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
            const Text('Humidity',
                style: TextStyle(color: Colors.white, fontSize: 15)),
          ]),
          Column(children: [
            Text('${weatherData.clouds}%',
                style: const TextStyle(color: Colors.white, fontSize: 20)),
            const Text('Clouds', style: TextStyle(color: Colors.white)),
          ]),
        ],
      ),
    ],
  );
}
