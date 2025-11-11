import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Home Screen.dart';


class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    // Scale animation (zoom)
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.decelerate),
    );

    // Fade animation
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    // Listen for animation status changes
    _controller.addListener(() {
      setState(() {});
    });



    _controller.forward();

    // Navigate to HomeScreen after animation + delay
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(Duration(milliseconds: 1000), () {
          Get.off(() => HomeScreen());
        });
      }

    });
  }

  @override
  void dispose() {
    // This method is called when the widget is permanently removed from the widget tree.
    // and releases the resources it was using. If we didn't do this, the controller
    // would continue to consume resources even after the splash screen is gone.
    _controller.dispose();

    // It's a required practice to call the `dispose` method of the parent class.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,

                  child: Image.asset(
                    'lib/assets/logo.png', // replace with your image
                    width: 200,
                    height: 200,
                  ),
              ),
            ),

          ),
          SizedBox(height: 50),
          SizedBox(
            width: 300,
            child: LinearProgressIndicator(
              value: _controller.value,
              color: Colors.indigo[600],
              minHeight: 5,
            ),
          )
        ],

      ),
    );
  }
}