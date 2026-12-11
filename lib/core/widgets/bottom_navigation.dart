import 'package:flutter/material.dart';


// ignore: must_be_immutable
class BottomNavigation extends StatelessWidget {
  PageController pageController;
  BottomNavigation({Key? key, required this.pageController}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    var primaryColor = Theme.of(context).primaryColor;

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 5,
      color: primaryColor,
      child: SizedBox(
        height: 63,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
                onPressed: (){
                  pageController.animateToPage(0, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
                },
                icon: const Icon(Icons.home)),
            const SizedBox(),
            IconButton(onPressed: (){
              pageController.animateToPage(1, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
            }, icon: const Icon(Icons.bookmark)),
          ],
        ),
      ),
    );
  }
}