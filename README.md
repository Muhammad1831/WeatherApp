<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/showroom/banner-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="docs/showroom/banner-light.svg" />
  <img src="docs/showroom/banner-light.svg" width="100%" alt="WeatherApp — Forecast and City Bookmarks" />
</picture>

<p align="center">
  <a href="#visual-preview"><b>VISUAL PREVIEW ↓</b></a> &nbsp;·&nbsp;
  <a href="#clean-architecture"><b>ARCHITECTURE ↓</b></a> &nbsp;·&nbsp;
  <a href="#run-locally"><b>RUN LOCALLY ↓</b></a>
</p>

## Overview

**WeatherApp** is a layered Flutter forecast client built while practicing **Clean Architecture** with **`flutter_bloc`**, **`GetIt`** dependency injection, and **`Dio`** REST networking against the OpenWeatherMap API. It separates remote DTOs and HTTP transport from pure domain entities, typed `DataState<T>` result wrappers, and reactive `HomeWeatherBloc` streams.

---

## Visual Preview

Real renders from the Flutter application showing current city weather, daily min/max metrics, and the 8-day horizontal forecast strip:

<p align="center">
  <img src="docs/showroom/forecast-london.png" width="34%" alt="WeatherApp forecast view for London showing clear sky, current temperature, high/low summary, and 8-day forecast" />
  <img src="docs/showroom/forecast-amsterdam.png" width="34%" alt="WeatherApp forecast view for Amsterdam showing light rain conditions and daily outlook" />
</p>

---

## Clean Architecture

```mermaid
flowchart LR
    UI["presentation/\nHomeScreen + HomeWeatherBloc"]
    UC["domain/use_cases/\nGetCurrentWeather & GetForecastWeather"]
    Repo["domain/repository/\nWeatherRepository Contract"]
    Impl["data/\nWeatherRepositoryImpl + ApiProvider (Dio)"]

    UI --> UC
    UC --> Repo
    Impl -. implements .-> Repo
```

```text
lib/
├── core/
│   ├── params/                  # Typed ForecastParams (lat / lon)
│   ├── resources/               # Generic DataSuccess<T> / DataFailed<T> wrapper
│   ├── use_case/                # Base UseCase<T, P> contract
│   ├── utils/                   # API configuration & Unix timestamp formatters
│   └── widgets/                 # Dynamic weather backgrounds, bottom nav, loading states
├── features/
│   ├── feature_weather/
│   │   ├── data/                # Dio ApiProvider, DTO models, repository implementation
│   │   ├── domain/              # Equatable entities, repository contract, use cases
│   │   └── presentation/        # HomeWeatherBloc, status unions, forecast screens & widgets
│   └── feature_bookmark/        # Saved cities feature scaffold
├── dependency_injection.dart    # GetIt singleton wiring
└── main.dart
```

---

## Tech Stack

| Concern | Packages |
| :--- | :--- |
| **Core & State** | Flutter 3.x · Dart 3.2+ · `flutter_bloc 8.1` · `equatable` |
| **DI & Networking** | `get_it 7.6` · `dio 5.4` |
| **UI & Formatting** | `smooth_page_indicator` · `loading_animation_widget` · `flutter_svg` · `intl` |

---

## Run Locally

Supply your OpenWeatherMap API key via `--dart-define` (no keys are hardcoded in source):

```bash
git clone https://github.com/Muhammad1831/WeatherApp.git
cd WeatherApp
flutter pub get
flutter run --dart-define=OPENWEATHER_API_KEY=your_openweather_api_key
```

---

## License & Contact

Released under the [MIT License](LICENSE).  
**Muhammad Saleh** — [Email](mailto:Muhammadsaleh1831@gmail.com) · [LinkedIn](https://www.linkedin.com/in/muhammad-saleh-95a80427b) · [GitHub](https://github.com/Muhammad1831)
