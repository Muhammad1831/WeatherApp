import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';

// class ForcastDayModel extends ForcastDayEntities {
//   ForcastDayModel({
//     double? lat,
//     double? lon,
//     String? timezone,
//     int? timezoneOffset,
//     Current? current,
//     List<Daily>? daily,
//     List<Alerts>? alerts,
//   }) : super(
//             lat: lat,
//             lon: lon,
//             timezone: timezone,
//             timezoneOffset: timezoneOffset,
//             current: current,
//             daily: daily,
//             alerts: alerts);

//   factory ForcastDayModel.fromejson(dynamic json) {
//     List<Daily> daily = [];
//     if (json["daily"] != null) {
//       json["daily"].forEach((element) {
//         daily.add(Daily.fromjson(element));
//       });
//     }

//     List<Alerts> alerts = [];
//     if (json["alerts"] != null) {
//       json["alerts"].forEach((element) {
//         alerts.add(Alerts.fromjson(element));
//       });
//     }

//     return ForcastDayModel(
//       lat: json["lat"].toDouble(),
//       lon: json["lon"].toDouble(),
//       timezone: json["timezone"],
//       timezoneOffset: json["timezone_offset"],
//       current:
//           json["current"] != null ? Current.fromejson(json["current"]) : null,
//       daily: daily,
//       alerts: alerts,
//     );
//   }
// }

// //  "alerts": [
// //  {
// //    "sender_name": "NWS Philadelphia - Mount Holly (New Jersey, Delaware, Southeastern Pennsylvania)",
// //    "event": "Small Craft Advisory",
// //    "start": 1684952747,
// //    "end": 1684988747,
// //    "description": "...SMALL CRAFT ADVISORY REMAINS IN EFFECT FROM 5 PM THIS\nAFTERNOON TO 3 AM EST FRIDAY...\n* WHAT...North winds 15 to 20 kt with gusts up to 25 kt and seas\n3 to 5 ft expected.\n* WHERE...Coastal waters from Little Egg Inlet to Great Egg\nInlet NJ out 20 nm, Coastal waters from Great Egg Inlet to\nCape May NJ out 20 nm and Coastal waters from Manasquan Inlet\nto Little Egg Inlet NJ out 20 nm.\n* WHEN...From 5 PM this afternoon to 3 AM EST Friday.\n* IMPACTS...Conditions will be hazardous to small craft.",
// //    "tags": ["Thunderstorm"]
// //  },
// //  ...
// //]
// class Alerts {
//   String? senderName;
//   String? event;
//   double? start;
//   double? end;
//   String? description;
//   List<String>? tags;

//   Alerts({
//     required this.senderName,
//     required this.event,
//     required this.start,
//     required this.end,
//     required this.description,
//     required this.tags,
//   });

//   Alerts.fromjson(dynamic json) {
//     senderName = json["sender_name"];
//     event = json["event"];
//     start = json["start"];
//     end = json["end"];
//     description = json["description"];
//     tags = json['tags'] != null ? json['tags'].cast<String>() : [];
//   }
// }

// //"daily":[
// //   {
// //      "dt":1684951200,
// //      "sunrise":1684926645,
// //      "sunset":1684977332,
// //      "moonrise":1684941060,
// //      "moonset":1684905480,
// //      "moon_phase":0.16,
// //      "summary":"Expect a day of partly cloudy with rain",
// //      "pressure":1016,
// //      "humidity":59,
// //      "dew_point":290.48,
// //      "wind_speed":3.98,
// //      "wind_deg":76,
// //      "wind_gust":8.92,
// //      "clouds":92,
// //      "pop":0.47,
// //      "rain":0.15,
// //      "uvi":9.23
// //   },
// //   ...
// //]
// class Daily {
//   double? dt;
//   double? sunrise;
//   double? sunset;
//   double? moonrise;
//   double? moonset;
//   double? moonPhase;
//   String? summary;
//   Temp? temp;
//   FeelsLike? feelsLike;
//   int? pressure;
//   int? humidity;
//   double? dewPoint;
//   double? windSpeed;
//   double? wingDeg;
//   double? windGust;
//   List<Weather>? weather;
//   int? clouds;
//   double? pop;
//   double? rain;
//   double? uvi;

//   Daily(
//       {required this.dt,
//       required this.sunrise,
//       required this.sunset,
//       required this.moonrise,
//       required this.moonset,
//       required this.moonPhase,
//       required this.summary,
//       required this.temp,
//       required this.feelsLike,
//       required this.pressure,
//       required this.humidity,
//       required this.dewPoint,
//       required this.windSpeed,
//       required this.wingDeg,
//       required this.windGust,
//       required this.weather,
//       required this.clouds,
//       required this.pop,
//       required this.rain,
//       required this.uvi});

//   Daily.fromjson(dynamic json) {
//     if (json["weather"] != null) {
//       weather = [];
//       json["weather"].forEach((element) {
//         weather!.add(Weather.fromjson(element));
//       });
//     }

//     dt = json["dt"];
//     sunrise = json["sunrise"];
//     sunset = json["sunset"];
//     moonrise = json["moonrise"];
//     moonset = json["moonset"];
//     moonPhase = json["moon_phase"];
//     summary = json["summary"];
//     temp = json["temp"] != null ? Temp.fromjson(json["temp"]) : null;
//     feelsLike = json["feels_like"] != null
//         ? FeelsLike.fromejson(json["feels_like"])
//         : null;
//     pressure = json["pressure"];
//     humidity = json["humidity"];
//     dewPoint = json["dew_point"];
//     windSpeed = json["wind_speed"];
//     wingDeg = json["wind_deg"];
//     windGust = json["wind_gust"];
//     clouds = json["clouds"];
//     // pop = json["pop"];
//     // rain = json["rain"];
//     // uvi = json["uvi"];
//   }
// }

// //"feels_like":{
// //   "day":299.21,
// //   "night":291.37,
// //   "eve":297.86,
// //   "morn":292.87
// //},
// class FeelsLike {
//   double? day;
//   double? night;
//   double? eve;
//   double? morn;

//   FeelsLike(
//       {required this.day,
//       required this.night,
//       required this.eve,
//       required this.morn});

//   FeelsLike.fromejson(dynamic json) {
//     day = json["day"];
//     night = json["night"];
//     eve = json["eve"];
//     morn = json["morn"];
//   }
// }

// //"temp":{
// //   "day":299.03,
// //   "min":290.69,
// //   "max":300.35,
// //   "night":291.45,
// //   "eve":297.51,
// //   "morn":292.55
// //},
// class Temp {
//   double? day;
//   double? min;
//   double? max;
//   double? night;
//   double? eve;
//   double? morn;

//   Temp({
//     required this.day,
//     required this.min,
//     required this.max,
//     required this.night,
//     required this.eve,
//     required this.morn,
//   });

//   Temp.fromjson(dynamic json) {
//     day = json["day"].toDouble();
//     min = json["min"].toDouble();
//     max = json["max"].toDouble();
//     night = json["night"].toDouble();
//     eve = json["eve"].toDouble();
//     morn = json["morn"].toDouble();
//   }
// }

// //"current":{
// //   "dt":1684929490,
// //   "sunrise":1684926645,
// //   "sunset":1684977332,
// //   "temp":292.55,
// //   "feels_like":292.87,
// //   "pressure":1014,
// //   "humidity":89,
// //   "dew_point":290.69,
// //   "uvi":0.16,
// //   "clouds":53,
// //   "visibility":10000,
// //   "wind_speed":3.13,
// //   "wind_deg":93,
// //   "wind_gust":6.71,
// //   "weather":[
// //      {
// //        "id":803,
// //        "main":"Clouds",
// //        "description":"broken clouds",
// //        "icon":"04d"
// //      }
// //   ]
// //},
// class Current {
//   double? dt;
//   double? sunrise;
//   double? sunset;
//   double? temp;
//   double? feelsLike;
//   int? pressure;
//   int? humidity;
//   double? dewPoint;
//   double? uvi;
//   int? clouds;
//   int? visibility;
//   double? windSpeed;
//   double? wingDeg;
//   double? windGust;
//   List<Weather>? weather;

//   Current({
//     required this.dt,
//     required this.sunrise,
//     required this.sunset,
//     required this.temp,
//     required this.feelsLike,
//     required this.pressure,
//     required this.humidity,
//     required this.dewPoint,
//     required this.uvi,
//     required this.clouds,
//     required this.visibility,
//     required this.windSpeed,
//     required this.wingDeg,
//     required this.windGust,
//     required this.weather,
//   });

//   Current.fromejson(dynamic json) {
//     dt = json["dt"];
//     sunrise = json["sunrise"];
//     sunset = json["sunset"];
//     temp = json["temp"].toDouble();
//     feelsLike = json["feels_like"].toDouble();
//     pressure = json["pressure"];
//     humidity = json["humidity"];
//     dewPoint = json["dew_point"].toDouble();
//     uvi = json["uvi"].toDouble();
//     clouds = json["clouds"];
//     visibility = json["visibility"];
//     windSpeed = json["wind_speed"].toDouble();
//     wingDeg = json["wing_deg"];
//     // windGust = json["windGust"];

//     if (json["weather"] != null) {
//       weather = [];
//       json["weather"].forEach((element) {
//         weather!.add(Weather.fromjson(element));
//       });
//     }
//   }
// }

// lat : 51.4215
// lon : 35.6944
// timezone : "Europe/Moscow"
// timezone_offset : 10800
// current : {"dt":1654413279,"sunrise":1654392221,"sunset":1654451279,"temp":20.73,"feels_like":20.58,"pressure":1017,"humidity":66,"dew_point":14.15,"uvi":3.4,"clouds":99,"visibility":10000,"wind_speed":1.84,"wind_deg":31,"wind_gust":2.13,"weather":[{"id":804,"main":"Clouds","description":"overcast clouds","icon":"04d"}]}
// daily : [{"dt":1654419600,"sunrise":1654392221,"sunset":1654451279,"moonrise":1654410000,"moonset":1654379580,"moon_phase":0.18,"temp":{"day":20.35,"min":11.73,"max":20.73,"night":12.1,"eve":17.87,"morn":15.13},"feels_like":{"day":20.09,"night":11.72,"eve":17.72,"morn":14.76},"pressure":1017,"humidity":63,"dew_point":13.08,"wind_speed":4.41,"wind_deg":2,"wind_gust":5.18,"weather":[{"id":500,"main":"Rain","description":"light rain","icon":"10d"}],"clouds":99,"pop":0.73,"rain":0.95,"uvi":5.32},{"dt":1654506000,"sunrise":1654478586,"sunset":1654537735,"moonrise":1654500780,"moonset":1654467240,"moon_phase":0.21,"temp":{"day":18.65,"min":9.55,"max":19.81,"night":12.28,"eve":18.85,"morn":10.73},"feels_like":{"day":18.19,"night":11.73,"eve":18.62,"morn":10.23},"pressure":1019,"humidity":62,"dew_point":11.28,"wind_speed":5.31,"wind_deg":4,"wind_gust":6.93,"weather":[{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}],"clouds":0,"pop":0,"uvi":6.67},{"dt":1654592400,"sunrise":1654564953,"sunset":1654624188,"moonrise":1654591620,"moonset":1654554660,"moon_phase":0.25,"temp":{"day":20.42,"min":11.15,"max":21.1,"night":12.97,"eve":18.82,"morn":12.69},"feels_like":{"day":20.06,"night":12.52,"eve":18.69,"morn":12.23},"pressure":1019,"humidity":59,"dew_point":12.21,"wind_speed":2.95,"wind_deg":352,"wind_gust":3.25,"weather":[{"id":803,"main":"Clouds","description":"broken clouds","icon":"04d"}],"clouds":76,"pop":0,"uvi":6.28},{"dt":1654678800,"sunrise":1654651324,"sunset":1654710639,"moonrise":1654682460,"moonset":1654641900,"moon_phase":0.27,"temp":{"day":20.58,"min":11.34,"max":21.6,"night":17.1,"eve":20.15,"morn":13.16},"feels_like":{"day":20.23,"night":16.72,"eve":20,"morn":12.75},"pressure":1020,"humidity":59,"dew_point":12.3,"wind_speed":2.22,"wind_deg":90,"wind_gust":2.44,"weather":[{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}],"clouds":0,"pop":0,"uvi":6.74},{"dt":1654765200,"sunrise":1654737697,"sunset":1654797088,"moonrise":1654773480,"moonset":1654729080,"moon_phase":0.31,"temp":{"day":21.12,"min":13.27,"max":21.57,"night":16.51,"eve":19.97,"morn":13.62},"feels_like":{"day":20.78,"night":16.15,"eve":19.9,"morn":13.13},"pressure":1018,"humidity":57,"dew_point":12.44,"wind_speed":2.43,"wind_deg":162,"wind_gust":2.97,"weather":[{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}],"clouds":4,"pop":0,"uvi":6.28},{"dt":1654851600,"sunrise":1654824074,"sunset":1654883534,"moonrise":1654864740,"moonset":1654816320,"moon_phase":0.34,"temp":{"day":22.05,"min":15.18,"max":22.11,"night":18.26,"eve":20.73,"morn":16.02},"feels_like":{"day":21.75,"night":17.81,"eve":20.66,"morn":15.71},"pressure":1018,"humidity":55,"dew_point":12.85,"wind_speed":2.09,"wind_deg":126,"wind_gust":1.81,"weather":[{"id":804,"main":"Clouds","description":"overcast clouds","icon":"04d"}],"clouds":99,"pop":0,"uvi":7},{"dt":1654938000,"sunrise":1654910453,"sunset":1654969977,"moonrise":1654956180,"moonset":1654903620,"moon_phase":0.38,"temp":{"day":23.54,"min":17.4,"max":24.31,"night":18.56,"eve":23.85,"morn":17.4},"feels_like":{"day":23.31,"night":18.53,"eve":24.04,"morn":16.95},"pressure":1018,"humidity":52,"dew_point":13.17,"wind_speed":2.35,"wind_deg":292,"wind_gust":3.12,"weather":[{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}],"clouds":2,"pop":0.2,"uvi":7},{"dt":1655024400,"sunrise":1654996836,"sunset":1655056418,"moonrise":1655047980,"moonset":1654991100,"moon_phase":0.42,"temp":{"day":23.18,"min":15.56,"max":23.64,"night":16.91,"eve":22.57,"morn":16.44},"feels_like":{"day":23.12,"night":16.67,"eve":22.66,"morn":16.57},"pressure":1016,"humidity":60,"dew_point":15.09,"wind_speed":4.04,"wind_deg":339,"wind_gust":4.82,"weather":[{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}],"clouds":1,"pop":0.12,"uvi":7}]
// alerts : [{"sender_name":"","event":"Thunderstorms","start":1654408800,"end":1654452000,"description":"","tags":["Thunderstorm"]},{"sender_name":"","event":"Гроза","start":1654408800,"end":1654452000,"description":"местами гроза","tags":["Thunderstorm"]}]

class ForecastDayModel extends ForcastDayEntities {
  ForecastDayModel({
    double? lat,
    double? lon,
    String? timezone,
    int? timezoneOffset,
    Current? current,
    List<Daily>? daily,
    List<Alerts>? alerts,
  }) : super(
            lat: lat,
            lon: lon,
            timezone: timezone,
            timezoneOffset: timezoneOffset,
            current: current,
            daily: daily,
            alerts: alerts);

  factory ForecastDayModel.fromJson(dynamic json) {
    /// convert daily from json
    List<Daily> daily = [];
    if (json['daily'] != null) {
      json['daily'].forEach((v) {
        daily.add(Daily.fromJson(v));
      });
    }

    /// convert alerts from json
    List<Alerts> alerts = [];
    if (json['alerts'] != null) {
      json['alerts'].forEach((v) {
        alerts.add(Alerts.fromJson(v));
      });
    }

    return ForecastDayModel(
        lat: json['lat'].toDouble(),
        lon: json['lon'].toDouble(),
        timezone: json['timezone'],
        timezoneOffset: json['timezone_offset'],
        current:
            json['current'] != null ? Current.fromJson(json['current']) : null,
        daily: daily,
        alerts: alerts);
  }
}

/// sender_name : ""
/// event : "Thunderstorms"
/// start : 1654408800
/// end : 1654452000
/// description : ""
/// tags : ["Thunderstorm"]

class Alerts {
  String? senderName;
  String? event;
  int? start;
  int? end;
  String? description;
  List<String>? tags;

  Alerts(
      {required this.senderName,
      required this.event,
      required this.start,
      required this.end,
      required this.description,
      required this.tags});

  Alerts.fromJson(dynamic json) {
    senderName = json['sendername'];
    event = json['event'];
    start = json['start'];
    end = json['end'];
    description = json['description'];
    tags = json['tags'] != null ? json['tags'].cast<String>() : [];
  }
}

/// dt : 1654419600
/// sunrise : 1654392221
/// sunset : 1654451279
/// moonrise : 1654410000
/// moonset : 1654379580
/// moon_phase : 0.18
/// temp : {"day":20.35,"min":11.73,"max":20.73,"night":12.1,"eve":17.87,"morn":15.13}
/// feels_like : {"day":20.09,"night":11.72,"eve":17.72,"morn":14.76}
/// pressure : 1017
/// humidity : 63
/// dew_point : 13.08
/// wind_speed : 4.41
/// wind_deg : 2
/// wind_gust : 5.18
/// weather : [{"id":500,"main":"Rain","description":"light rain","icon":"10d"}]
/// clouds : 99
/// pop : 0.73
/// rain : 0.95
/// uvi : 5.32

class Daily {
  int? dt;
  int? sunrise;
  int? sunset;
  int? moonrise;
  int? moonset;
  double? moonPhase;
  Temp? temp;
  FeelsLike? feelsLike;
  int? pressure;
  int? humidity;
  double? dewPoint;
  double? windSpeed;
  int? windDeg;
  double? windGust;
  List<Weather>? weather;
  int? clouds;
  double? pop;
  double? rain;
  double? uvi;
  Daily({
    required this.dt,
    required this.sunrise,
    required this.sunset,
    required this.moonrise,
    required this.moonset,
    required this.moonPhase,
    required this.temp,
    required this.feelsLike,
    required this.pressure,
    required this.humidity,
    required this.dewPoint,
    required this.windSpeed,
    required this.windDeg,
    required this.windGust,
    required this.weather,
    required this.clouds,
    required this.pop,
    required this.rain,
    required this.uvi,
  });

  Daily.fromJson(dynamic json) {
    dt = json['dt'];
    sunrise = json['sunrise'];
    sunset = json['sunset'];
    moonrise = json['moonrise'];
    moonset = json['moonset'];
    moonPhase = json['moon_phase'].toDouble();
    temp = json['temp'] != null ? Temp.fromJson(json['temp']) : null;
    feelsLike = json['feels_like'] != null
        ? FeelsLike.fromJson(json['feels_like'])
        : null;

    pressure = json['pressure'];

    humidity = json['humidity'];
    dewPoint = json['dew_point'].toDouble();

    windSpeed = json['wind_speed'].toDouble();
    windDeg = json['wind_deg'];
    windGust = json['wind_gust'].toDouble();
    if (json['weather'] != null) {
      weather = [];
      json['weather'].forEach((v) {
        weather?.add(Weather.fromJson(v));
      });
    }
    clouds = json['clouds'];
    // pop = json['pop'].toDouble();
    // rain = json['rain'].toDouble();
    // uvi = json['uvi'].toDouble();
  }
}

/// id : 500
/// main : "Rain"
/// description : "light rain"
/// icon : "10d"

class Weather {
  int? id;
  String? main;
  String? description;
  String? icon;
  Weather({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  Weather.fromJson(dynamic json) {
    id = json['id'];
    main = json['main'];
    description = json['description'];
    icon = json['icon'];
  }
}

/// day : 20.09
/// night : 11.72
/// eve : 17.72
/// morn : 14.76

class FeelsLike {
  double? day;
  double? night;
  double? eve;
  double? morn;

  FeelsLike({
    required this.day,
    required this.night,
    required this.eve,
    required this.morn,
  });

  FeelsLike.fromJson(dynamic json) {
    day = json['day'].toDouble();
    night = json['night'].toDouble();
    eve = json['eve'].toDouble();
    morn = json['morn'].toDouble();
  }
}

/// day : 20.35
/// min : 11.73
/// max : 20.73
/// night : 12.1
/// eve : 17.87
/// morn : 15.13

class Temp {
  double? day;
  double? min;
  double? max;
  double? night;
  double? eve;
  double? morn;
  Temp({
    required this.day,
    required this.min,
    required this.max,
    required this.night,
    required this.eve,
    required this.morn,
  });

  Temp.fromJson(dynamic json) {
    day = json['day'].toDouble();
    min = json['min'].toDouble();
    max = json['max'].toDouble();
    night = json['night'].toDouble();
    eve = json['eve'].toDouble();
    morn = json['morn'].toDouble();
  }
}

/// dt : 1654413279
/// sunrise : 1654392221
/// sunset : 1654451279
/// temp : 20.73
/// feels_like : 20.58
/// pressure : 1017
/// humidity : 66
/// dew_point : 14.15
/// uvi : 3.4
/// clouds : 99
/// visibility : 10000
/// wind_speed : 1.84
/// wind_deg : 31
/// wind_gust : 2.13
/// weather : [{"id":804,"main":"Clouds","description":"overcast clouds","icon":"04d"}]

class Current {
  int? dt;
  int? sunrise;
  int? sunset;
  double? temp;
  double? feelsLike;
  int? pressure;
  int? humidity;
  double? dewPoint;
  double? uvi;
  int? clouds;
  int? visibility;
  double? windSpeed;
  int? windDeg;
  double? windGust;
  List<Weather>? weather;
  Current({
    int? dt,
    int? sunrise,
    int? sunset,
    double? temp,
    double? feelsLike,
    int? pressure,
    int? humidity,
    double? dewPoint,
    double? uvi,
    int? clouds,
    int? visibility,
    double? windSpeed,
    int? windDeg,
    double? windGust,
    List<Weather>? weather,
  }) {
    dt = dt;
    sunrise = sunrise;
    sunset = sunset;
    temp = temp;
    feelsLike = feelsLike;
    pressure = pressure;
    humidity = humidity;
    dewPoint = dewPoint;
    uvi = uvi;
    clouds = clouds;
    visibility = visibility;
    windSpeed = windSpeed;
    windDeg = windDeg;
    windGust = windGust;
    weather = weather;
  }

  Current.fromJson(dynamic json) {
    dt = json['dt'];
    sunrise = json['sunrise'];
    sunset = json['sunset'];
    temp = json['temp'].toDouble();
    feelsLike = json['feels_like'].toDouble();

    pressure = json['pressure'];
    humidity = json['humidity'];
    dewPoint = json['dew_point'].toDouble();
    uvi = json['uvi'].toDouble();
    clouds = json['clouds'];
    visibility = json['visibility'];

    windSpeed = json['wind_speed'].toDouble();
    windDeg = json['wind_deg'];
    // _windGust = json['wind_gust'].toDouble() ?? 0;

    if (json['weather'] != null) {
      weather = [];
      json['weather'].forEach((v) {
        weather?.add(Weather.fromJson(v));
      });
    }
  }
}
