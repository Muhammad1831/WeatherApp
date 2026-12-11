import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/resources/data_state.dart';
import 'package:weather/features/feature_weather/data/data_source/remote/api_provider.dart';
import 'package:weather/features/feature_weather/data/models/current_city_model.dart';
import 'package:weather/features/feature_weather/data/models/forcast_day_model.dart';
import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';
import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';
import 'package:weather/features/feature_weather/domain/repository/weather_repository.dart';

class WeatherRepositoryImplementation extends WeatherRepository {
  ApiProvider apiProvider;
  WeatherRepositoryImplementation(this.apiProvider);

  @override
  Future<DataState<CurrentCityEntities>> fetchCurrentWeatherData(
      String cityName) async {
    try {
      var response = await apiProvider.getCurrentWeather(cityName);
      if (response.statusCode == 200) {
        CurrentCityEntities currentCityEntities =
            CurrentCityModel.fromjson(response.data);
        return DataSuccess(currentCityEntities);
      } else {
        return const DataFailed("Something went wrong. try again...");
      }
    } catch (e) {
      return const DataFailed("please check your connection...");
    }
  }

  @override
  Future<DataState<ForcastDayEntities>> fetchForcastWeatherData(
      ForecastParams params) async {
    try {
      var response = await apiProvider.sendRequest7DaysForcast(params);
      if (response.statusCode == 200) {
        ForcastDayEntities forcastDayEntities =
            ForecastDayModel.fromJson(response.data);
        return DataSuccess(forcastDayEntities);
      } else {
        return const DataFailed("Something Went Wrong. try again...");
      }
    } catch (_) {
      return const DataFailed("please check your connection...");
    }
  }
}
