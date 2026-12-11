import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/resources/data_state.dart';
import 'package:weather/core/use_case/use_case.dart';
import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';
import 'package:weather/features/feature_weather/domain/repository/weather_repository.dart';

class GetForcastWeatherUseCase
    implements UseCase<DataState<ForcastDayEntities>, ForecastParams> {
  final WeatherRepository weatherRepository;
  GetForcastWeatherUseCase(this.weatherRepository);

  @override
  Future<DataState<ForcastDayEntities>> call(ForecastParams params) {
    return weatherRepository.fetchForcastWeatherData(params);
  }
}
