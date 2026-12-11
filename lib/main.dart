import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/core/widgets/main_wrapper.dart';
import 'package:weather/dependency_injection.dart';
import 'package:weather/features/feature_weather/presentation/bloc/home_weather_bloc.dart';

void main() async {
  // init dependency injection
  await setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(providers: [
        BlocProvider(create: (context) => locator<HomeWeatherBloc>()),
      ], child: MainWrapper()),
    );
  }
}
