import 'package:car_rental_app/screens/Login_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'TopCurveClipper.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          ClipPath(
            clipper: TopCurveClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.60,
              width: double.infinity,
              color: const Color(0xFFF5C400), // app_color
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// LOGO CIRCLE
                  Container(
                    height: 150,
                    width: 150,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFFF9C4),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.directions_car,
                        size: 80,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// APP NAME
                  const Text(
                    "Smart Ride",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// TAGLINE
                  const Text(
                    "Rent a Car Fast & Easy",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// HEADLINE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Book your ride now!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 40),

          /// LOGIN BUTTON
          ElevatedButton(
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.black,
    minimumSize: const Size(160, 48),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(24),
    ),
    ),
    onPressed: () {
    showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => LoginBottomSheet(
          onShown: () {
        Future.delayed(const Duration(milliseconds: 150), () {
        FocusScope.of(context).requestFocus(_phoneFocusNode);
        });
        },
    ),
    );
    },
    child: const Text(
    "Login",
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.yellow,
    ),
    ),
    ),

  const SizedBox(height: 40),

          /// SIGN UP TEXT
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account? ",
                style: TextStyle(fontSize: 12),
              ),
              Text(
                "Sign up here",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

final FocusNode _phoneFocusNode = FocusNode();

