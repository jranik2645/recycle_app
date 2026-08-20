import 'package:flutter/material.dart';
import 'package:recycle_app/pages/auth/login.dart';

import '../services/widget_support.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Image.asset("assets/images/onboard.png"),
            const SizedBox(height: 50.0),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Recycle your waste products",
                style: AppWidget.healinetextstyle(32),
              ),
            ),
            const SizedBox(height: 30.0),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Text(
                "Easily collect household waste and generate less waste",
                style: AppWidget.normaltextstyle(18),
              ),
            ),
            const SizedBox(height: 90),
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => const Login()));
              },
              child: Material(
                elevation: 5.0,
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  height: 70,
                  width: MediaQuery.of(context).size.width / 2,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      "Get Started",
                      style: AppWidget.whitetextstyle(24),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
