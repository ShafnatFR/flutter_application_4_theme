import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  final bool isTablet;
  const SecondScreen({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen - Photos')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (!isTablet) {
            // Mobile ListView
            return ListView.builder(
              itemCount: 1000,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.network(
                    'https://picsum.photos/id/${index + 1}/400/300',
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.error)),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                );
              },
            );
          } else {
            // Tablet GridView
            bool isLandscape =
                MediaQuery.of(context).orientation == Orientation.landscape;
            int crossAxisCount = isLandscape ? 5 : 2;

            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 1000,
              itemBuilder: (context, index) {
                return Image.network(
                  'https://picsum.photos/id/${index + 1}/400/300',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Icon(Icons.error)),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
