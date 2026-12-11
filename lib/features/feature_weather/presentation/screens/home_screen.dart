import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:weather/core/params/forcast_params.dart';
import 'package:weather/core/widgets/background.dart';
import 'package:weather/core/widgets/loading.dart';
import 'package:weather/features/feature_weather/data/models/forcast_day_model.dart';
import 'package:weather/features/feature_weather/domain/entities/current_city_entities.dart';
import 'package:weather/features/feature_weather/domain/entities/forcast_day_entities.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_forcast_weather_status.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_weather_bloc.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_current_weather_status.dart';
import 'package:weather/features/feature_weather/presentation/widgets/day_weather_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String cityName = 'London';
  final PageController pageController = PageController(initialPage: 0);
  ForecastParams? forecastParams;

  get curve => null;

  @override
  void initState() {
    super.initState();
    BlocProvider.of<HomeWeatherBloc>(context)
        .add(LoadCurrentWeatherEvent(cityName));
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        BlocBuilder<HomeWeatherBloc, HomeWeatherState>(
          buildWhen: (previous, current) {
            if (previous.currentWeatherStatus == current.currentWeatherStatus) {
              return false;
            } else {
              return true;
            }
          },
          builder: (context, state) {
            if (state.currentWeatherStatus is CurrentWeatherLoading) {
              return const Expanded(child: Loading(size: 50));
            }

            if (state.currentWeatherStatus is CurrentWeatherCompleted) {
              final CurrentWeatherCompleted currentWeatherCompleted =
                  state.currentWeatherStatus as CurrentWeatherCompleted;
              final CurrentCityEntities currentCityEntities =
                  currentWeatherCompleted.currentCityEntities;
              forecastParams = ForecastParams(
                  lat: currentCityEntities.coord!.lat!,
                  lon: currentCityEntities.coord!.lon!);
              BlocProvider.of<HomeWeatherBloc>(context)
                  .add(LoadForcastWeatherEvent(forecastParams!));

              return Expanded(
                child: ListView(children: [
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.02),
                    child: SizedBox(
                      height: 400,
                      width: width,
                      child: PageView.builder(
                        controller: pageController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        allowImplicitScrolling: true,
                        itemCount: 2,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return Column(
                              children: [
                                const SizedBox(
                                  height: 40,
                                ),
                                Text(
                                  currentCityEntities.name.toString(),
                                  style: const TextStyle(
                                      fontSize: 30,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Text(
                                  // Todays weather
                                  currentCityEntities.weather![0].description
                                      .toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                AppBackground.setIconForMain(
                                    description: currentCityEntities
                                        .weather![0].description,
                                    height: 80),
                                const SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  // Todays weather
                                  '${currentCityEntities.main!.temp!.round()}\u00B0',
                                  style: const TextStyle(
                                    fontSize: 50,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/high-temperature.png',
                                          height: 25,
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          '${currentCityEntities.main!.tempMax!.round()}\u00B0',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Container(
                                        color: Colors.white,
                                        width: 2,
                                        height: 50,
                                      ),
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/low-temperature.png',
                                          height: 25,
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          '${currentCityEntities.main!.tempMin!.round()}\u00B0',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            );
                          } else {
                            return Container(
                              color: Colors.yellow,
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Center(
                      child: SmoothPageIndicator(
                          controller: pageController, // PageController
                          count: 2,
                          effect: const ExpandingDotsEffect(
                              spacing: 8,
                              radius: 5,
                              dotWidth: 10,
                              dotHeight: 10,
                              paintStyle: PaintingStyle.fill,
                              dotColor: Colors.grey,
                              activeDotColor:
                                  Colors.white), // your preferred effect
                          onDotClicked: (index) {
                            pageController.animateToPage(index,
                                duration: const Duration(microseconds: 500),
                                curve: Curves.linear);
                          })),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                    child: Container(
                      height: 2,
                      width: width,
                      color: Colors.grey,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 12),
                    child: SizedBox(
                      height: 100,
                      width: width,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Center(
                          child: BlocBuilder<HomeWeatherBloc, HomeWeatherState>(
                            builder: (context, state) {
                              if (state.forcastWeatherStatus
                                  is ForcastWeatherLoading) {
                                return const Loading(size: 30);
                              }
                              if (state.forcastWeatherStatus
                                  is ForcastWeatherCompleted) {
                                ForcastWeatherCompleted
                                    forcastWeatherCompleted =
                                    state.forcastWeatherStatus
                                        as ForcastWeatherCompleted;
                                ForcastDayEntities forcastDayEntities =
                                    forcastWeatherCompleted.forcastDayEntities;
                                List<Daily> mainDaily =
                                    forcastDayEntities.daily!;

                                return ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 8,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return DaysWeatherView(
                                      daily: mainDaily[index],
                                    );
                                  },
                                );
                              }
                              if (state.forcastWeatherStatus
                                  is ForcastWeatherError) {
                                return const Center(child: Text('Error...'));
                              }
                              return Container();
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    child: Container(
                      height: 2,
                      width: width,
                      color: Colors.grey,
                    ),
                  ),
                ]),
              );
            }

            if (state.currentWeatherStatus is CurrentWeatherError) {
              return const Center(
                  child: Text(
                'Error...',
                style: TextStyle(color: Colors.white, fontSize: 28),
              ));
            }
            return Container();
          },
        ),
      ]),
    );
  }
}
