import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:weather/cubit/get_weather/get_state.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_api.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(InitWeather());

  final dio = Dio();

  WeatherModel? weatherModel;

  void getWeather({String loction = 'Assuit'}) async {
    emit(LoadingWeather());
    try {
      weatherModel = await WeatherApi().getWeather(location: loction);
      if (weatherModel != null) {
        emit(SuccesWeather());
      } else {
        emit(FailureWeather(
            error: "Error in getting data weatherModel => null"));
      }
    } catch (e) {
      emit(FailureWeather(error: e.toString()));
    }
  }
}
