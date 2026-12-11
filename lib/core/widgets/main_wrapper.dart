import 'package:flutter/material.dart';
import 'package:weather/core/widgets/background.dart';
import 'package:weather/core/widgets/bottom_navigation.dart';
import 'package:weather/features/feature_bookmark/presentation/screens/boodmark_screen.dart';
import 'package:weather/features/feature_weather/presentation/screens/home_screen.dart';

class MainWrapper extends StatelessWidget {
  MainWrapper({super.key});

  final PageController pageController = PageController(initialPage: 0);
  @override
  Widget build(BuildContext context) {
    List<Widget> pageViewWidget = [const HomeScreen(), const BookMarkScreen()];
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: BottomNavigation(pageController: pageController),
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AppBackground.getBackGroundImage(), fit: BoxFit.cover)),
        child: Center(
          child: PageView(
            controller: pageController,
            children: pageViewWidget,
          ),
        ),
      ),
    );
  }
}
// Center(
//           child: ClipPath(
//             clipper: CustomClipPath(),
//             child: Container(
//               height: MediaQuery.of(context).size.height * 0.6,
//               width: MediaQuery.of(context).size.width * 0.8,
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(colors: [
//                   Color.fromARGB(255, 233, 208, 15),
//                   Color.fromARGB(255, 15, 233, 233)
//                 ], end: Alignment.topCenter, begin: Alignment.bottomCenter),
//               ),
//             ),
//           ),
//         )


// class MainWrapper extends StatefulWidget {
//   const MainWrapper({super.key});

//   @override
//   State<MainWrapper> createState() => _MainWrapperState();
// }

// class _MainWrapperState extends State<MainWrapper> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     BlocProvider.of<HomeWeatherBloc>(context)
//         .add(LoadCurrentWeatherEvent(cityName: "Tehran"));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(backgroundColor: Colors.blue[300]),
//         body: BlocBuilder<HomeWeatherBloc, HomeWeatherState>(
//           builder: (context, state) {
//             if (state.currentWeatherStatus is CurrentWeatherLoading) {
//               return const Center(child: Text('Loading...'));
//             }

//             if (state.currentWeatherStatus is CurrentWeatherCompleted) {
//               final CurrentWeatherCompleted currentWeatherCompleted =
//                   state.currentWeatherStatus as CurrentWeatherCompleted;
//               final CurrentCityEntities currentCityEntities =
//                   currentWeatherCompleted.currentCityEntities;
//               return Center(child: Text(currentCityEntities.name.toString()));
//             }

//             if (state.currentWeatherStatus is CurrentWeatherError) {
//               return const Center(child: Text('Error...'));
//             }
//             return Container();
//           },
//         ),
//       ),
//     );
//   }
// }
