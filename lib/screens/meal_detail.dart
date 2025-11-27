import 'package:flutter/material.dart';

class MealDetailScreen extends StatelessWidget {
  final String title;

  const MealDetailScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    // Dummy data makanan
    final dummyData = {
      "Chicken Katsu": {
        "image": "https://images.unsplash.com/photo-1604908177525-44018e106a7b",
        "desc": "Chicken katsu adalah ayam fillet tepung yang digoreng renyah ala Jepang.",
        "price": "25.000",
      },
      "Chicken Teriyaki": {
        "image": "https://images.unsplash.com/photo-1608138273723-afaa1a9eaea5",
        "desc": "Ayam teriyaki dengan saus manis gurih khas Jepang.",
        "price": "28.000",
      }
    };

    final food = dummyData[title]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            food["image"]!,
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Rp ${food['price']}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.orange,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              food["desc"]!,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
