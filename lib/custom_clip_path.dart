import 'package:flutter/material.dart';

class CustomClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double border = 50;
    path.moveTo(0, size.height * 0.33);

    path.lineTo(0, size.height - border);
    path.quadraticBezierTo(0, size.height, border, size.height);

    path.lineTo(size.width - border, size.height);
    path.quadraticBezierTo(
        size.width, size.height, size.width, size.height - border);

    path.lineTo(size.width, border);
    path.quadraticBezierTo(size.width, 0, size.width - border * 3, border * 2);

    path.lineTo(border, size.height * 0.33 + 20);
    path.quadraticBezierTo(
        0, size.height * 0.33 + border, 0, size.height * 0.33 + border * 2);

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) {
    return true;
  }
}
