import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/business_logic/cubit/weather_cubit.dart';

class SearchScreen extends StatelessWidget {
   SearchScreen({super.key});
  String? cityName ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              SizedBox(height: 150),
              Text("Search", style: TextStyle(fontSize: 30, color: Colors.black)),
              SizedBox(height: 50,),
              TextField(
                onChanged: (data){
                  cityName=data;
                },
                onSubmitted: (data){
                  cityName=data;
                  BlocProvider.of<WeatherCubit>(context).getWeather(cityName: cityName!);
                  Navigator.pop(context);
                },
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.black),
                  suffixIcon: Icon(Icons.search, color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
