import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class AppBackground {
  static AssetImage getBackGroundImage() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('kk').format(now);
    if (6 <= int.parse(formattedDate) && int.parse(formattedDate) <= 18) {
      return const AssetImage('assets/images/background-light.jpg');
    } else if (18 < int.parse(formattedDate) &&
        int.parse(formattedDate) <= 24) {
      return const AssetImage('assets/images/background-light.jpg');
    } else if (1 <= int.parse(formattedDate) && int.parse(formattedDate) < 6) {
      return const AssetImage('assets/images/background-light.jpg');
    } else {
      return const AssetImage('assets/images/background-light.jpg');
    }
  }

  static Image setIconForMain({description, double? height}) {
    if (description == "clear sky") {
      return Image(
          height: height,
          image: const AssetImage(
            'assets/images/clear-sky.png',
          ));
    } else if (description == "few clouds") {
      return Image(
          height: height,
          image: const AssetImage('assets/images/few-clouds.png'));
    } else if (description == "scattered clouds") {
      return Image(
          height: height,
          image: const AssetImage('assets/images/scattered-clouds.png'));
    } else if (description.contains("clouds")) {
      return Image(
          height: height,
          image: const AssetImage('assets/images/scattered-clouds.png'));
    } else if (description.contains("shower rain")) {
      return Image(
          height: height,
          image: const AssetImage('assets/images/shower-rain.png'));
    } else if (description.contains("thunderstorm")) {
      return Image(
          height: height,
          image: const AssetImage('assets/images/thunderstorm.png'));
    } else if (description.contains("drizzle")) {
      return Image(
          height: height, image: const AssetImage('assets/images/rain.png'));
    } else if (description.contains("rain")) {
      return Image(
          height: height, image: const AssetImage('assets/images/rain.png'));
    } else if (description.contains("snow")) {
      return Image(
          height: height, image: const AssetImage('assets/images/snow.png'));
    } else if (description.contains("tornado")) {
      return Image(
          height: height, image: const AssetImage('assets/images/tornado.png'));
    } else {
      return Image(
          height: height, image: const AssetImage('assets/images/windy.png'));
    }
  }
}
