import 'package:equatable/equatable.dart';
import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';

abstract class CurrentWeatherStatus extends Equatable {}

class CurrentWeatherLoading extends CurrentWeatherStatus {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CurrentWeatherCompleted extends CurrentWeatherStatus {
  final CurrentCityEntities currentCityEntities;
  CurrentWeatherCompleted({required this.currentCityEntities});

  @override
  // TODO: implement props
  List<Object?> get props => [currentCityEntities];
}

class CurrentWeatherError extends CurrentWeatherStatus {
  final String message;
  CurrentWeatherError({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
