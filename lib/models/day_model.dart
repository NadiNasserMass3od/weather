import 'package:weather/models/condition_model.dart';

class DayModel {
  double maxtempC;
  double mintempC;
  double avgtempC;
  ConditionModel condition;

  DayModel({
    required this.maxtempC,
    required this.mintempC,
    required this.avgtempC,
    required this.condition,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) => DayModel(
        maxtempC: json["maxtemp_c"].toDouble(),
        mintempC: json["mintemp_c"].toDouble(),
        avgtempC: json["avgtemp_c"].toDouble(),
        condition: ConditionModel.fromJson(json["condition"]),
      );
}
