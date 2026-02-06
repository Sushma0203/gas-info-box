import 'package:flutter/material.dart';

class CarouselPageViewWidget extends StatefulWidget {
  const CarouselPageViewWidget({super.key});

  @override
  _CarouselPageViewWidgetState createState() => _CarouselPageViewWidgetState();
}

class _CarouselPageViewWidgetState extends State<CarouselPageViewWidget> {
  final PageController _pageController = PageController(viewportFraction: 0.8);

  final List<String> images = [
    'assets/image1.jpg',
    'assets/image2.jpg',
    // Add more image paths
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        controller: _pageController,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage(images[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
