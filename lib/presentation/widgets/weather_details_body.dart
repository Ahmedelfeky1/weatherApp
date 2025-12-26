import 'package:flutter/material.dart';


import '../../data/models/weather_model.dart';

class WeatherDetailsBody extends StatelessWidget {
  final WeatherModel weatherModel;
  const WeatherDetailsBody({super.key,required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(image: AssetImage(weatherModel.getImage()),height: 200,width: 200,),
        Text(
          weatherModel.cityName,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
            color: Color(0xffFFFFFF),
          ),
        ),
        SizedBox(height: 10,),
        Text(
          "updated at  ${weatherModel.time.hour}:${weatherModel.time.minute}",
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontSize: 16,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 10,),

        Text(
          "${weatherModel.temperature}\u00B0C",
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontSize: 16,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Max: ${weatherModel.maxTemperature}\u00B0C",
              style: TextStyle(
                color: Color(0xffFFFFFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
            SizedBox(width: 50),
            Text(
              "Min: ${weatherModel.minTemperature}\u00B0C",
              style: TextStyle(
                color: Color(0xffFFFFFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
        SizedBox(height: 30),
        Text(
          weatherModel.weatherStateName,
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }
}
