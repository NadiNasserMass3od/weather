import 'package:weather/models/condition_model.dart';

class CurrentModel {
  int lastUpdatedEpoch;
  String lastUpdated;
  double tempC;
  int isDay;
  ConditionModel condition;

  CurrentModel({
    required this.lastUpdatedEpoch,
    required this.lastUpdated,
    required this.tempC,
    required this.isDay,
    required this.condition,
  });

  factory CurrentModel.fromJson(Map<String, dynamic> json) => CurrentModel(
        lastUpdatedEpoch: json["last_updated_epoch"] ?? 0,
        lastUpdated: json["last_updated"] ?? '',
        tempC: json["temp_c"].toDouble(),
        isDay: json["is_day"],
        condition: ConditionModel.fromJson(json["condition"]),
      );
}
