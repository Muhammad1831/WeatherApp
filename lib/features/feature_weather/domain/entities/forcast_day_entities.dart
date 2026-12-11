import 'package:weather/features/feature_weather/data/models/forcast_day_model.dart';

class ForcastDayEntities {
  double? lat;
  double? lon;
  String? timezone;

  //"timezone_offset":-18000,
  int? timezoneOffset;
  Current? current;
  List<Daily>? daily;
  List<Alerts>? alerts;

  ForcastDayEntities(
      {required this.lat,
      required this.lon,
      required this.timezone,
      required this.timezoneOffset,
      required this.current,
      required this.daily,
      required this.alerts});
  // @override
  // List<Object?> get props => [
  //       lat,
  //       lon,
  //       timezone,
  //       timezoneOffset,
  //       current,
  //       daily,
  //       alerts,
  //     ];

  // @override
  // bool? get stringify => true;
}
