import 'package:flutter/material.dart';

class StartMenu extends StatelessWidget {
  const StartMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      // We wrap the whole text in an IgnorePointer so taps pass through directly to Flame
      child: IgnorePointer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.touch_app,
              color: Colors.white,
              size: 60,
              shadows: [
                Shadow(color: Colors.black, blurRadius: 10, offset: Offset(2, 2)),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'TOUCH TO START',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                shadows: [
                  Shadow(
                    color: Colors.black,
                    blurRadius: 10,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
