import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class CustomHeader extends StatefulWidget {
  const CustomHeader({super.key});

  @override
  _CustomHeaderState createState() => _CustomHeaderState();
}

class _CustomHeaderState extends State<CustomHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Smooth GPU-accelerated animation
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width; // ✅ Move here

    _animation = Tween<double>(begin: -80, end: screenWidth).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut, // Smoother animation
      ),
    );
    return SizedBox(
      height: 150, // Fixed height
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Header
          Container(
            height: 150,
            decoration: BoxDecoration(
              // color: const Color(0xFF9B1C31), // Crimson Color
              color: getColorByTheme(
                context: context,
                colorClass: AppColors.primaryColor,
              ), // Crimson Color
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
          ),

          // "Namaste" Greeting
          Positioned(
            left: 16,
            top: 40,
            child: Text(
              "नमस्ते, [User]!",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "Kalam",
              ),
            ),
          ),

          // **Optimized Birds Flying Animation**
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(_animation.value, 10), // Move bird smoothly
                child: child,
              );
            },
            child: SvgPicture.asset(
              'assets/flying_bird.svg', // Bird image
              height: 100,
              width: 100,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
