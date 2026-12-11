import 'package:dio/dio.dart';
import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/utils/constants.dart';

class ApiProvider {
  final Dio dio = Dio();
  final String apiKey = Constants.apiKeys1;

  Future<dynamic> getCurrentWeather(String cityName) async {
    final response = await dio.get(
      '${Constants.baseUrl}/data/2.5/weather',
      queryParameters: {
        'q': cityName,
        'appid': apiKey,
        'units': 'metric',
      },
    );
    return response;
  }

  Future<dynamic> sendRequest7DaysForcast(ForecastParams params) async {
    final response = await dio.get(
      '${Constants.baseUrl}/data/2.8/onecall',
      queryParameters: {
        'lat': params.lat,
        'lon': params.lon,
        'exclude': 'minutely,hourly',
        'appid': apiKey,
        'units': 'metric',
      },
    );
    return response;
  }
}
