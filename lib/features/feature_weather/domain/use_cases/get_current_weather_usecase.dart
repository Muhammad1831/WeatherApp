import 'package:weather/core/resources/data_state.dart';
import 'package:weather/core/use_case/use_case.dart';
import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';
import 'package:weather/features/feature_weather/domain/repository/weather_repository.dart';

class GetCurrentWeatherUseCase
    extends UseCase<DataState<CurrentCityEntities>, String> {
  final WeatherRepository weatherRepository;
  GetCurrentWeatherUseCase(this.weatherRepository);

  @override
  Future<DataState<CurrentCityEntities>> call(String pram) {
    return weatherRepository.fetchCurrentWeatherData(pram);
  }
}
