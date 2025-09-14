import 'splash_screen.dart';
import 'package:flutter/material.dart';
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3B1C98), Color(0xFF1F1F4E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),//LinearGradient
        ), //BoxDecoration
        child: SafeArea(
          child: Stack(
            children: [
              // nút back
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const SplashScreen()),
                      (route) => false,
                    );
                  },
                ),
              ),
              Center(
                child: Text("Hello!"),
              ),
            ],
          ),
        ),
      ),//Container
    ); //Scaffold
  }
}