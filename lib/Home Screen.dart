import 'package:assignment2/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to Home Screen!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent[100],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                )
              ),
              onPressed: () {
                Get.to(() => SplashScreen());
              },
              child: Text("Go to Splash Screen",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black)),

            ),
          ],
        ),
      ),
    );
  }
}