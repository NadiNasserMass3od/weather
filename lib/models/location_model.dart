class LocationModel {
  String name;
  String region;
  String country;
  String tzId;
  String localtime;

  LocationModel({
    required this.name,
    required this.region,
    required this.country,
    required this.tzId,
    required this.localtime,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
        name: json["name"],
        region: json["region"],
        country: json["country"],
        tzId: json["tz_id"],
        localtime: json["localtime"],
      );
}
