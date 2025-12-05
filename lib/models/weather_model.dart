import 'dart:convert';

import 'package:weather/models/current_model.dart';
import 'package:weather/models/forecast_model.dart';
import 'package:weather/models/location_model.dart';

WeatherModel watherFromJson(String str) =>
    WeatherModel.fromJson(json.decode(str));

class WeatherModel {
  LocationModel location;
  CurrentModel current;
  ForecastModel forecast;

  WeatherModel({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
        location: LocationModel.fromJson(json["location"]),
        current: CurrentModel.fromJson(json["current"]),
        forecast: ForecastModel.fromJson(json["forecast"]),
      );
}
