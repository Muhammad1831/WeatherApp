part of 'home_weather_bloc.dart';

abstract class HomeWeatherEvent {}

class LoadCurrentWeatherEvent extends HomeWeatherEvent {
  final String cityName;
  LoadCurrentWeatherEvent(this.cityName);
}

class LoadForcastWeatherEvent extends HomeWeatherEvent {
  final ForecastParams forecastParams;
  LoadForcastWeatherEvent(this.forecastParams);
}
