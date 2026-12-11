part of 'home_weather_bloc.dart';

class HomeWeatherState extends Equatable {
  final CurrentWeatherStatus currentWeatherStatus;
  final ForcastWeatherStatus forcastWeatherStatus;
  const HomeWeatherState(
      {required this.currentWeatherStatus, required this.forcastWeatherStatus});

  HomeWeatherState copyWith(
      {CurrentWeatherStatus? newCurrentWeatherStatus,
      ForcastWeatherStatus? newForcastWeatherStatus}) {
    return HomeWeatherState(
        currentWeatherStatus: newCurrentWeatherStatus ?? currentWeatherStatus,
        forcastWeatherStatus: newForcastWeatherStatus ?? forcastWeatherStatus);
  }

  @override
  List<Object?> get props => [
    currentWeatherStatus,
    forcastWeatherStatus
  ];
}
