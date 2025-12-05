class ConditionModel {
  String text;
  String icon;

  ConditionModel({
    required this.text,
    required this.icon,
  });

  factory ConditionModel.fromJson(Map<String, dynamic> json) => ConditionModel(
        text: json["text"],
        icon: json["icon"],
      );
}
