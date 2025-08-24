import 'package:flutter/material.dart';

class Launch1Screen extends StatefulWidget {
  const Launch1Screen({super.key});

  @override
  State<Launch1Screen> createState() => _Launch1ScreenState();
}

class _Launch1ScreenState extends State<Launch1Screen> {
  @override
  void initState() {
    super.initState();
    // Navigate to the next screen after a short delay
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacementNamed('/launch2');
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get the primary color from the theme
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: primaryColor, // Use the vibrant blue as background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for the monitor icon/image
            // In a real app, you would use an Image.asset or Image.network
            // For now, using a simple Icon to represent it.
            Image.asset(
              'assets/monitor_icon.png', // Assuming you have an image asset named monitor_icon.png
              height: 150,
              width: 150,
              errorBuilder: (context, error, stackTrace) {
                // Fallback if the image asset is not found
                return Icon(
                  Icons.monitor,
                  size: 150,
                  color: Theme.of(context).colorScheme.onPrimary,
                );
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Monyter',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary, // White text
                  ),
            ),
          ],
        ),
      ),
    );
  }
}