import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/resources/data_state.dart';
import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';
import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';

abstract class WeatherRepository {
  Future<DataState<CurrentCityEntities>> fetchCurrentWeatherData(
      String cityName);

  Future<DataState<ForcastDayEntities>> fetchForcastWeatherData(
      ForecastParams params);
}
