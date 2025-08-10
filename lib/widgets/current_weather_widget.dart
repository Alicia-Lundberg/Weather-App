import 'package:flutter/material.dart';
import '../weather_data.dart';

Widget currentWeather(WeatherData weatherData) {
  return Container(
    margin: const EdgeInsets.only(top: 30, bottom: 20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Image(
          width: 200,
          height: 200,
          image: AssetImage(
              'images/new/${weatherData.weather![0].icon}.png'), //! is used to check null, if null then it will not show
        ),
        Text(weatherData.condition,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
            )),
        Text('${weatherData.temperature.round()}°C',
            style: const TextStyle(
              fontSize: 45,
              color: Colors.white,
            )),
      ],
    ),
  );
}
