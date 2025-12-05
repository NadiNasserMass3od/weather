import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather/models/weather_model.dart';

class WeatherApi {
  final dio = Dio();

  Future<WeatherModel?> getWeather({required String location}) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? apiKey = prefs.getString('api_key');
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception("API Key not found");
      }
      Response response = await dio.get(
        "http://api.weatherapi.com/v1/forecast.json",
        queryParameters: {
          'key': apiKey,
          'q': location,
          'days': '3',
          'aqi': 'no',
          'alerts': 'no',
        },
      );
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
