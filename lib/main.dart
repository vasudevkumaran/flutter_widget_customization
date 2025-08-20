// main.dart
import 'package:flutter/material.dart';

// This is the main entry point of the application.
void main() {
  runApp(const MyApp());
}

// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Customization Demo',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const CustomizationExamplesPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// The main page that will display all our examples.
class CustomizationExamplesPage extends StatelessWidget {
  const CustomizationExamplesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Customization Examples'),
      ),
      // We use a ListView to ensure the content is scrollable on smaller screens.
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Example 1 Section ---
          const Text(
            '1. Using Constructor Parameters',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'The most common way. We customize the Container and Text widgets by passing values to their properties like color, padding, style, etc.',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16.0),
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Text(
              'Hello, Flutter!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.deepPurple,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 40, thickness: 2),

          // --- Example 2 Section ---
          const Text(
            '2. Widget Composition',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'We build a new widget by combining several other widgets. This "IconTextButton" is made from a GestureDetector, Container, Row, Icon, and Text.',
          ),
          const SizedBox(height: 16),
          // Here we use the custom widget we created below.
          Center(
            child: IconTextButton(
              icon: Icons.download,
              label: 'Download',
              onPressed: () {
                // This will print to the debug console when the button is tapped.
                print('Composition Button Tapped!');
              },
            ),
          ),
          const Divider(height: 40, thickness: 2),

          // --- Example 3 Section ---
          const Text(
            '3. Extending Widgets (Inheritance)',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'We create a reusable widget by extending StatelessWidget. This "ProductCard" can be used anywhere in the app to display a product consistently.',
          ),
          const SizedBox(height: 16),
          // Here we use the custom widget we created below.
          const Center(
            child: ProductCard(
              imageUrl: 'https://placehold.co/400x300.png',
              productName: 'Flutter Framework',
              price: '\$25.00',
            ),
          ),
        ],
      ),
    );
  }
}

// --- Widget for Example 2: COMPOSITION ---
class IconTextButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const IconTextButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.teal,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // Keep the row compact
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}


// --- Widget for Example 3: INHERITANCE ---
class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final String price;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.productName,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.antiAlias, // Clips the image to the card's border radius
      child: SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    price,
                    style: TextStyle(fontSize: 16, color: Colors.grey[800]),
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