import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:weather_app/business_logic/cubit/weather_cubit.dart';
import 'package:weather_app/business_logic/cubit/weather_cubit.dart';
import 'package:weather_app/presentation/screens/search_screen.dart';
import '../widgets/no_data_body.dart';
import '../widgets/weather_details_body.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/bg.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading) {
              return Center(
                child: SpinKitDoubleBounce(color: Colors.white, size: 50),
              );
            } else if (state is WeatherSuccess) {
              return WeatherDetailsBody(weatherModel: state.weatherModel);
            } else if (state is WeatherError) {
              return Center(child: Text(state.message));
            } else {
              return NoDataBody();
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SearchScreen()),
            );
          },
          child: Icon(Icons.search, color: Color(0xff48319D), size: 35),
        ),
      ),
    );
  }
}
