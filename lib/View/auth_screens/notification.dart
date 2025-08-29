// ignore_for_file: deprecated_member_use

   import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'payment_screen.dart';

class NotificationPopupScreen extends StatelessWidget {
  const NotificationPopupScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 30, 1, 44),
              Color.fromARGB(255, 227, 194, 242),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Back Arrow
              Positioned(
                top: 20,
                left: 16,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: Colors.white, size: 30),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PaymentScreen(),
                      ),
                    );
                    debugPrint("Back arrow pressed");
                  },
                ),
              ),

              Positioned(
                bottom:1,
                left: screenWidth * 0.15,
                child: Image.asset(
                  'assets/car.png',
                  height: screenHeight * 0.4, // Responsive height
                  width: screenWidth * 0.7, // Responsive width
                ),
              ),

              Center(
                child: Container(
                  margin: const EdgeInsets.only(
                      bottom: 10), // Adjusted to move higher
                  width: screenWidth * 0.8,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black26 ,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Bell Icon with Sound Waves
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(100, 90),
                            painter: SoundWavePainter(),
                          ),
                          const Icon(
                            Icons.notifications,
                            color: Colors.blue,
                            size: 50,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Notification Text
                      const Text(
                        "Allow Sea Cars to send you notifications?",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // First Divider
                      const Divider(color: Colors.white38, thickness: 2),
                      // "Allow" Button
                      GestureDetector(
                        onTap: ()  {
                          debugPrint("Allow pressed");
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          child: const Text(
                            "Allow",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      // Second Divider
                      const Divider(color: Colors.white38, thickness: 2),
                      // "Don't Allow" Button
                      GestureDetector(
                        onTap: () {
                          debugPrint("Don't Allow pressed");
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          child: const Text(
                            "Don't Allow",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SoundWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Draw sound waves on the left side
    for (int i = 1; i <= 2; i++) {
      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(centerX - 30, centerY),
          radius: 10.0 * i,
        ),
        1.5, // Start angle
        3.0, // Sweep angle
        false,
        paint,
      );
    }

    // Draw sound waves on the right side
    for (int i = 1; i <= 2; i++) {
      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(centerX + 30, centerY),
          radius: 10.0 * i,
        ),
        -1.5, // Start angle
        3.0, // Sweep angle
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
