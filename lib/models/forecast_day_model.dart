import 'package:weather/models/day_model.dart';

class ForecastdayModel {
  DateTime date;
  DayModel day;

  ForecastdayModel({
    required this.date,
    required this.day,
  });

  factory ForecastdayModel.fromJson(Map<String, dynamic> json) =>
      ForecastdayModel(
        date: DateTime.parse(json["date"]),
        day: DayModel.fromJson(json["day"]),
      );
}
