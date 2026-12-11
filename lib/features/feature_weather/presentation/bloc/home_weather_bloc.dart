import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/resources/data_state.dart';
import 'package:weather/features/feature_weather/domain/use_cases/get_current_weather_usecase.dart';
import 'package:weather/features/feature_weather/domain/use_cases/get_forcast_weather_usecase.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_current_weather_status.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_forcast_weather_status.dart';
part 'home_weather_event.dart';
part 'home_weather_state.dart';

class HomeWeatherBloc extends Bloc<HomeWeatherEvent, HomeWeatherState> {
  final GetCurrentWeatherUseCase getCurrentWeatherUseCase;
  final GetForcastWeatherUseCase getForcastWeatherUseCase;

  HomeWeatherBloc(this.getCurrentWeatherUseCase, this.getForcastWeatherUseCase)
      : super(HomeWeatherState(
            currentWeatherStatus: CurrentWeatherLoading(),
            forcastWeatherStatus: ForcastWeatherLoading())) {
    on<LoadCurrentWeatherEvent>((event, emit) async {
      emit(state.copyWith(newCurrentWeatherStatus: CurrentWeatherLoading()));
      DataState dataState = await getCurrentWeatherUseCase(event.cityName);
      if (dataState is DataSuccess) {
        emit(state.copyWith(
            newCurrentWeatherStatus:
                CurrentWeatherCompleted(currentCityEntities: dataState.data)));
      }
      if (dataState is DataFailed) {
        emit(state.copyWith(
            newCurrentWeatherStatus:
                CurrentWeatherError(message: dataState.error!)));
      }
    });
    on<LoadForcastWeatherEvent>((event, emit) async {
      emit(state.copyWith(newForcastWeatherStatus: ForcastWeatherLoading()));
      DataState dataState =
          await getForcastWeatherUseCase(event.forecastParams);
      if (dataState is DataSuccess) {
        emit(state.copyWith(
            newForcastWeatherStatus: ForcastWeatherCompleted(dataState.data)));
      }
      if (dataState is DataFailed) {
        emit(state.copyWith(
            newForcastWeatherStatus: ForcastWeatherError(dataState.error!)));
      }
    });
  }
}
