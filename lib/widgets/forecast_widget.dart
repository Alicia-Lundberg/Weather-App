import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../weather_data.dart'; // Import the ForecastData class

String getDay(final day) {
  DateTime time = DateTime.fromMillisecondsSinceEpoch(day * 1000);
  final x = DateFormat('EEE').format(time);
  return x;
}

Widget forecast(List<Daily> forecastList) {
  return Container(
    margin: const EdgeInsets.only(top: 50),
    height: 200,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white.withOpacity(0.2)),
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: forecastList.length,
      itemBuilder: (BuildContext context, int index) {
        var forecastData = forecastList[index];
        return Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 8, 46, 60).withOpacity(0.2)),
          child: Column(
            children: [
              Image(
                width: 60,
                height: 60,
                image: AssetImage(
                    'images/new/${forecastData.weather![0].icon}.png'),
              ),
              Text(
                forecastData.weather![0].main!,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              Text(
                '${forecastData.main?.temp?.round()}°C',
                style: const TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              Text(
                getDay(forecastData.dt!),
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              Text(
                getTime(forecastData.dt!),
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

String getTime(int timestamp) {
  DateTime time = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  return DateFormat('H:mm').format(time); // Format as hour:minute
}




//Text('Humidity: ${forecastData.humidity.toString()}'),