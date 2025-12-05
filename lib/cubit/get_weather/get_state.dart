class WeatherState {}

class InitWeather extends WeatherState {}

class LoadingWeather extends WeatherState {}

class SuccesWeather extends WeatherState {}

class FailureWeather extends WeatherState {
  FailureWeather({required String error});
}
