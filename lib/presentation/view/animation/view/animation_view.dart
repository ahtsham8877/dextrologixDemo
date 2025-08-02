import 'package:dextrologix_demo/app/app_constant/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimationScreen extends StatelessWidget {
  const AnimationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          _buildBottomText(),
          _buildAnimatedImageGrid(screenHeight),
          _buildCenterText(),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color.fromARGB(255, 222, 169, 8),
            Color.fromARGB(255, 255, 217, 28),
            Color.fromARGB(255, 222, 169, 8),
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }

  Widget _buildBottomText() {
    return Positioned(
      bottom: 4,
      left: 12,
      child: Text(
        'must select in increments of 2 valid Mix & Match options to Receive discount',
        textAlign: TextAlign.center,
        style: GoogleFonts.anton(
          textStyle: const TextStyle(
            fontSize: 20,
            color: Colors.black,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedImageGrid(double screenHeight) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTopImageRow(screenHeight),
          _buildMiddleImageRow(screenHeight),
          _buildBottomImageRow(screenHeight),
        ],
      )
          .animate()
          .rotate(
            duration: 17000.ms,
            begin: 0.0,
            end: -1,
            delay: 4000.ms,
          )
          .scaleY(
            begin: 1.0,
            end: 0.85,
            duration: 1500.ms,
            curve: Curves.easeInOut,
          ),
    );
  }

  Widget _buildTopImageRow(double screenHeight) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenHeight * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildAnimatedImage(AppAssets.sandwich, 200, 1000.ms),
          _buildAnimatedImage(AppAssets.cookies, 200, 1500.ms),
        ],
      ),
    );
  }

  Widget _buildMiddleImageRow(double screenHeight) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenHeight * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildAnimatedImage(AppAssets.drinks, 180, 2000.ms),
          _buildAnimatedImage(AppAssets.salad, 200, 2500.ms),
        ],
      ),
    );
  }

  Widget _buildBottomImageRow(double screenHeight) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildAnimatedImage(AppAssets.breadSlice, 250, 3000.ms),
        _buildAnimatedImage(AppAssets.pizza, 250, 3500.ms),
      ],
    );
  }

  Widget _buildAnimatedImage(String asset, double width, Duration delay) {
    return Image.asset(asset, width: width)
        .animate()
        .fadeIn(duration: 500.ms, delay: delay)
        .scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1))
        .rotate(
          duration: 17000.ms,
          begin: 0.0,
          end: 1,
          delay: 4000.ms,
        );
  }

  Widget _buildCenterText() {
    return Center(
      child: Transform.rotate(
        angle: -0.07,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outline Text
            Positioned(
              left: 2,
              top: 2,
              child: Text(
                'MIX &\nMATCH!\n\$5.99',
                textAlign: TextAlign.center,
                style: GoogleFonts.anton(
                  textStyle: TextStyle(
                    fontSize: 80,
                    height: 0.90,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 3
                      ..color = Colors.white,
                  ),
                ),
              ),
            ),
            // Filled Text
            Text(
              'MIX &\nMATCH!\n\$5.99',
              textAlign: TextAlign.center,
              style: GoogleFonts.anton(
                textStyle: const TextStyle(
                  fontSize: 80,
                  color: Colors.black,
                  height: 0.90,
                ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .slideY(begin: -2, end: 0, duration: 500.ms, curve: Curves.easeInOut)
        .scale(
            begin: const Offset(0.5, 0.5),
            end: const Offset(1, 1),
            duration: 600.ms)
        .fadeIn(duration: 400.ms);
  }
}
