import 'package:weather/models/forecast_day_model.dart';

class ForecastModel {
  List<ForecastdayModel> forecastday;

  ForecastModel({
    required this.forecastday,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) => ForecastModel(
        forecastday: List<ForecastdayModel>.from(
            json["forecastday"].map((x) => ForecastdayModel.fromJson(x))),
      );
}
