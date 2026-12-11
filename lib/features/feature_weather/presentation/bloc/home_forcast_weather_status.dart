import 'package:equatable/equatable.dart';
import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';

abstract class ForcastWeatherStatus extends Equatable {}

class ForcastWeatherLoading extends ForcastWeatherStatus {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ForcastWeatherCompleted extends ForcastWeatherStatus {
  final ForcastDayEntities forcastDayEntities;
  ForcastWeatherCompleted(this.forcastDayEntities);

  @override
  // TODO: implement props
  List<Object?> get props => [forcastDayEntities];
}

class ForcastWeatherError extends ForcastWeatherStatus {
  final String message;
  ForcastWeatherError(this.message);

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
