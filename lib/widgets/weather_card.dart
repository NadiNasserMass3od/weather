import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:weather/colors/colors.dart';
import 'package:weather/cubit/get_weather/get_cubit.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/get_icon_url.dart';

class WeatherCard extends StatefulWidget {
  final int weatherDay;

  const WeatherCard({
    super.key,
    required this.weatherDay,
  });

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  @override
  Widget build(BuildContext context) {
    WeatherModel weatherModel =
        BlocProvider.of<WeatherCubit>(context).weatherModel!;
    return Container(
      width: MediaQuery.of(context).size.width * 0.28,
      padding: EdgeInsets.fromLTRB(15, 15, 15, 15),
      decoration: BoxDecoration(
        color: white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: MediaQuery.of(context).size.height * 0.01,
        children: [
          Text(
            DateFormat("E d").format(
                weatherModel.forecast.forecastday[widget.weatherDay].date),
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.06,
              color: white,
            ),
          ),
          Text(
            weatherModel
                .forecast.forecastday[widget.weatherDay].day.condition.text,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.05,
              overflow: TextOverflow.ellipsis,
              color: white,
            ),
          ),
          Image.network(
            getIcon(
                  weatherModel.forecast.forecastday[widget.weatherDay].day
                      .condition.text,
                ) ??
                '',
          ),
          Text(
            weatherModel.forecast.forecastday[widget.weatherDay].day.avgtempC
                .toString(),
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.07,
              color: white,
            ),
          ),
        ],
      ),
    );
  }
}
