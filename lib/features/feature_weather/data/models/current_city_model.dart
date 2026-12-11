import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';

/// coord : {"lon":51.4215,"lat":35.6944}
/// weather : [{"id":800,"main":"Clear","description":"clear sky","icon":"01d"}]
/// base : "stations"
/// main : {"temp":29.84,"feels_like":28.01,"temp_min":29.84,"temp_max":29.99,"pressure":1017,"humidity":13}
/// visibility : 10000
/// wind : {"speed":3.09,"deg":180}
/// clouds : {"all":0}
/// dt : 1654412796
/// sys : {"type":2,"id":47737,"country":"IR","sunrise":1654391936,"sunset":1654444014}
/// timezone : 16200
/// id : 112931
/// name : "Tehran"
/// cod : 200

class CurrentCityModel extends CurrentCityEntities {
  const CurrentCityModel({
    Coord? coord,
    List<Weather>? weather,
    String? base,
    Main? main,
    int? visibility,
    Wind? wind,
    Rain? rain,
    Clouds? clouds,
    int? dt,
    Sys? sys,
    int? timezone,
    int? id,
    String? name,
    int? cod,
  }) : super(
            coord: coord,
            weather: weather,
            base: base,
            main: main,
            visibility: visibility,
            wind: wind,
            rain: rain,
            clouds: clouds,
            dt: dt,
            sys: sys,
            timezone: timezone,
            id: id,
            name: name,
            cod: cod);

  factory CurrentCityModel.fromjson(dynamic json) {
    List<Weather> weather = [];
    if (json['weather'] != null) {
      json['weather'].forEach((element) {
        weather.add(Weather.fromjson(element));
      });
    }

    return CurrentCityModel(
      coord: json['coord'] != null ? Coord.fromjson(json['coord']) : null,
      weather: weather,
      base: json['base'],
      main: json['main'] != null ? Main.fromjson(json['main']) : null,
      visibility: json['visibility'],
      wind: json['wind'] != null ? Wind.fromjson(json['wind']) : null,
      rain: json['rain'] != null ? Rain.fromjson(json['rain']) : null,
      clouds: json['clouds'] != null ? Clouds.fromjson(json['clouds']) : null,
      dt: json['dt'],
      sys: json['sys'] != null ? Sys.fromjson(json['sys']) : null,
      timezone: json['timezone'],
      id: json['id'],
      name: json['name'],
      cod: json['cod'],
    );
  }
}

// "type": 2,
// "id": 2075663,
// "country": "IT",
// "sunrise": 1661834187,
// "sunset": 1661882248
class Sys {
  int? type;
  int? id;
  String? country;
  int? sunrise;
  int? sunset;

  Sys(this.type, this.id, this.country, this.sunrise, this.sunset);

  Sys.fromjson(dynamic json) {
    type = json['type'];
    id = json['id'];
    country = json['country'];
    sunrise = json['sunrise'];
    sunset = json['sunset'];
  }
}

// "all": 100
class Clouds {
  int? all;

  Clouds({this.all});

  Clouds.fromjson(dynamic json) {
    all = json['all'];
  }
}

// "1h": 3.16
class Rain {
  double? time;

  Rain({this.time});

  Rain.fromjson(dynamic json) {
    time = json['1h'];
  }
}

// "speed": 0.62,
// "deg": 349,
// "gust": 1.18
class Wind {
  double? speed;
  int? deg;
  double? gust;

  Wind({this.speed, this.deg, this.gust});

  Wind.fromjson(dynamic json) {
    speed = json['speed'];
    deg = json['deg'];
    gust = json['gust'];
  }
}

// "temp": 298.48,
// "feels_like": 298.74,
// "temp_min": 297.56,
// "temp_max": 300.05,
// "pressure": 1015,
// "humidity": 64,
// "sea_level": 1015,
// "grnd_level": 933
class Main {
  double? temp;
  double? feelsLike;
  double? tempMin;
  double? tempMax;
  int? pressure;
  int? humidity;
  int? seaLevel;
  int? grndLevel;

  Main(this.temp, this.feelsLike, this.tempMin, this.tempMax, this.pressure,
      this.humidity, this.seaLevel, this.grndLevel);

  Main.fromjson(dynamic json) {
    temp = json['temp'];
    feelsLike = json['feels_like'];
    tempMin = json['temp_min'];
    tempMax = json['temp_max'];
    pressure = json['pressure'];
    humidity = json['humidity'];
    seaLevel = json['sea_level'];
    grndLevel = json['grnd_level'];
  }
}

// "id": 501,
// "main": "Rain",
// "description": "moderate rain",
// "icon": "10d"
class Weather {
  int? id;
  String? main;
  String? description;
  String? icon;

  Weather({this.id, this.main, this.description, this.icon});

  Weather.fromjson(dynamic json) {
    id = json['id'];
    main = json['main'];
    description = json['description'];
    icon = json['icon'];
  }
}

// "lon": 10.99,
// "lat": 44.34
class Coord {
  double? lon;
  double? lat;

  Coord({this.lon, this.lat});

  Coord.fromjson(dynamic json) {
    lon = json['lon'];
    lat = json['lat'];
  }
}