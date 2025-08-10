class WeatherData {
  final String cityName;
  final double temperature;
  final String condition;
  final int humidity;
  final double windSpeed; //should be double
  final int clouds;
  String? icon;
  List<Weather>? weather;

  WeatherData(
      {required this.cityName,
      required this.temperature,
      required this.condition,
      required this.humidity,
      required this.windSpeed,
      required this.weather,
      required this.clouds,
      this.icon});

  factory WeatherData.fromJson(Map<String?, dynamic> json) {
    return WeatherData(
        cityName: json['name'],
        temperature: json['main']['temp'],
        condition: json['weather'][0]['main'],
        humidity: json['main']['humidity'],
        windSpeed: json['wind']['speed'],
        clouds: json['clouds']['all'],
        icon: json['weather'][0]['icon'],
        weather: (json['weather'] as List<dynamic>?)
            ?.map((e) => Weather.fromJson(e as Map<String?, dynamic>))
            .toList());
  }
}

class Weather {
  int? id;
  String? main;
  String? description;
  String? icon;

  Weather({this.id, this.main, this.description, this.icon});

  // from json
  factory Weather.fromJson(Map<String?, dynamic> json) => Weather(
        id: json['id'] as int?,
        main: json['main'] as String?,
        description: json['description'] as String?,
        icon: json['icon'] as String?,
      );

  Map<String?, dynamic> toJson() => {
        'id': id,
        'main': main,
        'description': description,
        'icon': icon,
      };
}

class WeatherDataDaily {
  List<Daily> daily;
  WeatherDataDaily({required this.daily});

  factory WeatherDataDaily.fromJson(Map<String, dynamic> json) =>
      WeatherDataDaily(
          daily: List<Daily>.from(json['daily'].map((e) => Daily.fromJson(e))));
}

class Daily {
  int? dt;
  Main? main;
  int? humidity;

  List<Weather>? weather;

  Daily({
    this.dt,
    this.main,
    this.humidity,
    this.weather,
  });

  factory Daily.fromJson(Map<String, dynamic> json) => Daily(
        dt: json['dt'] as int?,
        main: Main.fromJson(json['main'] as Map<String, dynamic>),
        humidity:
            json['main']['humidity'] as int, // Extract humidity from main field
        weather: (json['weather'] as List<dynamic>?)
            ?.map((e) => Weather.fromJson(e as Map<String?, dynamic>))
            .toList(),
      );
}

class Main {
  double? temp;

  Main({this.temp});

  factory Main.fromJson(Map<String, dynamic> json) => Main(
        temp: (json['temp'] as num?)?.toDouble(),
      );
}
