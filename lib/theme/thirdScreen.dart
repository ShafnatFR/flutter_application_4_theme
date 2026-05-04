import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const ThirdScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Screen - Settings')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Current Theme: ${isDark ? "Dark" : "Light"}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onToggleTheme,
              child: Text('Toggle to ${isDark ? "Light" : "Dark"} Mode'),
            ),
          ],
        ),
      ),
    );
  }
}
