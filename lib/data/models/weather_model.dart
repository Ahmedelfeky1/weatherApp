class WeatherModel {
  final DateTime time;
  final double temperature;
  final double maxTemperature;
  final double minTemperature;
  final String weatherStateName;
  final String cityName;

  WeatherModel({
    required this.cityName,
    required this.time,
    required this.temperature,
    required this.maxTemperature,
    required this.minTemperature,
    required this.weatherStateName,
  });

  factory WeatherModel.fromJson(dynamic data) {
    final jsonData = data["forecast"]["forecastday"][0]["day"];
    return WeatherModel(
      cityName: data["location"]["name"],
      time: DateTime.parse(data["current"]["last_updated"]),
      temperature: jsonData["avgtemp_c"],
      maxTemperature: jsonData["maxtemp_c"],
      minTemperature: jsonData["mintemp_c"],
      weatherStateName: jsonData["condition"]["text"],
    );
  }
  String getImage() {
    switch (weatherStateName) {
      case 'Sunny':
      case 'Clear':
      case 'Partly cloudy':
        return 'assets/images/sunny.png';

      case 'Blizzard':
      case 'Patchy snow possible':
      case 'Patchy sleet possible':
      case 'Patchy freezing drizzle possible':
      case 'Blowing snow':
      case 'Patchy light snow':
      case 'Light snow':
      case 'Patchy moderate snow':
      case 'Moderate snow':
      case 'Patchy heavy snow':
      case 'Heavy snow':
        return 'assets/images/snow.png';

      case 'Freezing fog':
      case 'Fog':
      case 'Mist':
      case 'Overcast':
      case 'Cloudy':
        return 'assets/images/Sun cloud angled rain.png';

      case 'Patchy rain possible':
      case 'Patchy light rain':
      case 'Light rain':
      case 'Moderate rain at times':
      case 'Moderate rain':
      case 'Heavy rain at times':
      case 'Heavy rain':
      case 'Light rain shower':
      case 'Moderate or heavy rain shower':
      case 'Torrential rain shower':
        return 'assets/images/Moon cloud mid rain.png';

      case 'Thundery outbreaks possible':
      case 'Patchy light rain with thunder':
      case 'Moderate or heavy rain with thunder':
      case 'Patchy light snow with thunder':
      case 'Moderate or heavy snow with thunder':
        return 'assets/images/Tornado.png';

      default:
        return 'assets/images/cloud angled rain.png';
    }
  }
  @override
  String toString() {
    return "time: $time, temperature: $temperature, maxTemperature: $maxTemperature, minTemperature: $minTemperature";
  }
}
