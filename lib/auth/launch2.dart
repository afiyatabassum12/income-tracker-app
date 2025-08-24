import 'package:flutter/material.dart';
import 'package:flutter_application_3/auth/loginscreen.dart';
import 'package:flutter_application_3/auth/signupscreen.dart';

class Launch2Screen extends StatelessWidget {
  const Launch2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color onPrimaryColor = Theme.of(context).colorScheme.onPrimary;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      backgroundColor: primaryColor, // Vibrant blue background
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Monyter Title
            Text(
              'Monyter',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: onPrimaryColor,
                  ),
            ),
            const SizedBox(height: 16),

            // Description text
            Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: onPrimaryColor.withOpacity(0.8),
                  ),
            ),
            const SizedBox(height: 48),

            // Log In Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: onPrimaryColor, // White background for button
                  foregroundColor: primaryColor, // Blue text
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Log In',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: primaryColor,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Sign Up Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignUpScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: secondaryColor, // Light green background
                  foregroundColor: onPrimaryColor, // White text
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Sign Up',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: onPrimaryColor,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Forgot Password? Text Button
            TextButton(
              onPressed: () {
                // Handle forgot password logic here
              },
              child: Text(
                'Forgot Password?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: onPrimaryColor.withOpacity(0.7),
                      decoration: TextDecoration.underline,
                      decorationColor: onPrimaryColor.withOpacity(0.7),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}