import 'package:get_it/get_it.dart';
import 'package:weather/features/feature_weather/data/data_source/remote/api_provider.dart';
import 'package:weather/features/feature_weather/data/repository/weather_repository_implementation.dart';
import 'package:weather/features/feature_weather/domain/repository/weather_repository.dart';
import 'package:weather/features/feature_weather/domain/use_cases/get_current_weather_usecase.dart';
import 'package:weather/features/feature_weather/domain/use_cases/get_forcast_weather_usecase.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_weather_bloc.dart';

GetIt locator = GetIt.instance;

setup() {
  // ApiProvider
  locator.registerSingleton<ApiProvider>(ApiProvider());

  // Repositories
  locator.registerSingleton<WeatherRepository>(
      WeatherRepositoryImplementation(locator()));

  // Use Case
  locator.registerSingleton<GetForcastWeatherUseCase>(
      GetForcastWeatherUseCase(locator()));

  locator.registerSingleton<GetCurrentWeatherUseCase>(
      GetCurrentWeatherUseCase(locator()));

  locator.registerSingleton<HomeWeatherBloc>(
      HomeWeatherBloc(locator(), locator()));
}
