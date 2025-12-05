import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/colors/colors.dart';
import 'package:weather/cubit/get_weather/get_cubit.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/get_icon_url.dart';

class WeatherInfo extends StatefulWidget {
  const WeatherInfo({super.key});

  @override
  State<WeatherInfo> createState() => _WeatherInfoState();
}

class _WeatherInfoState extends State<WeatherInfo> {
  @override
  Widget build(BuildContext context) {
    WeatherModel weatherModel =
        BlocProvider.of<WeatherCubit>(context).weatherModel!;
    return Column(
      spacing: MediaQuery.of(context).size.height * 0.04,
      children: [
        Row(
          children: [
            Icon(
              Icons.location_on,
              color: white,
              size: MediaQuery.of(context).size.width * 0.2,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  weatherModel.location.region,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.09,
                    color: white,
                  ),
                ),
                Text(
                  weatherModel.location.country,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.06,
                    color: white,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: MediaQuery.of(context).size.width * 0.06,
          children: [
            Column(
              children: [
                Text(
                  weatherModel.current.condition.text,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.06,
                    color: white,
                  ),
                ),
                Text(
                  weatherModel.current.tempC.toString(),
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.09,
                    color: white,
                  ),
                ),
              ],
            ),
            Image.network(
              getIcon(weatherModel.current.condition.text) ?? '',
            ),
          ],
        ),
      ],
    );
  }
}

// https://api.weatherapi.com/v1/current.json?key=72af7d1bda644f3cabf11313250412&q=Egypt&aqi=no
// https://api.weatherapi.com/v1/forecast.json?key=72af7d1bda644f3cabf11313250412&q=Egypt&days=3&aqi=no&alerts=no
