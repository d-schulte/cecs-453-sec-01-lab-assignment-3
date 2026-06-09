// Lab assignment 3 - Scrollable List
// Group: Colin Schulte, Dylan Schulte

import 'package:flutter/material.dart';

// Affirmation class to store text and image path
class Affirmation {
  final String text;
  final String image;

  Affirmation({required this.text, required this.image});
}

// List of affirmations to display
List<Affirmation> affirmations = [
  Affirmation(text: 'I am strong.', image: 'assets/images/image1.jpg'),
  Affirmation(text: 'I believe in myself.', image: 'assets/images/image2.jpg'),
  Affirmation(
    text:
        'Each day is a new opportunity to grow and be a better version of myself.',
    image: 'assets/images/image3.jpg',
  ),
  Affirmation(text: 'I am loved.', image: 'assets/images/image4.jpg'),
  Affirmation(text: 'I am valued.', image: 'assets/images/image5.jpg'),
  Affirmation(text: 'I am able to change.', image: 'assets/images/image6.jpg'),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Affirmations App',
      home: Scaffold(
        // Scrollable list of affirmations
        body: ListView.builder(
          itemBuilder: (BuildContext context, int index) {
            return Card.filled(
              // Round border and clip image to match border
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              // Display affirmation data
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Make image cover entire card
                  Image.asset(
                    affirmations[index].image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  // Display affirmation with padding
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      affirmations[index].text,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ],
              ),
            );
          },
          itemCount: affirmations.length,
        ),
      ),
    );
  }
}
