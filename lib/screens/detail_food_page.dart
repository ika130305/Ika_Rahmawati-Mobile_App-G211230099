import 'package:flutter/material.dart';

class DetailFoodPage extends StatelessWidget {
  final String name;
  final Color color;

  const DetailFoodPage({
    super.key,
    required this.name,
    required this.color,
  });

  final Map<String, dynamic> dummyFood = const {
    "Nasi Goreng": {
      "desc": "Nasi goreng spesial dengan topping ayam & telur.",
      "price": "18.000",
      "rating": 4.8,
    },
    "Sate Ayam": {
      "desc": "Sate ayam bumbu kacang + lontong.",
      "price": "22.000",
      "rating": 4.6,
    },
    "Bakso": {
      "desc": "Bakso urat jumbo kuah gurih spesial.",
      "price": "15.000",
      "rating": 4.7,
    },
    "Mie Ayam": {
      "desc": "Mie ayam original kecap manis + ayam cincang.",
      "price": "14.000",
      "rating": 4.5,
    },
    "Ayam Geprek": {
      "desc": "Ayam geprek level 1–10, sambal bawang.",
      "price": "17.000",
      "rating": 4.8,
    },
    "Rendang": {
      "desc": "Daging rendang khas Padang empuk & berbumbu.",
      "price": "28.000",
      "rating": 4.9,
    },
    "Ayam Bakar": {
      "desc": "Ayam bakar manis pedas dengan lalapan.",
      "price": "20.000",
      "rating": 4.6,
    },
    "Seblak": {
      "desc": "Seblak krupuk pedas level 1–15.",
      "price": "13.000",
      "rating": 4.4,
    },
    "Soto Ayam": {
      "desc": "Soto ayam bening gurih.",
      "price": "12.000",
      "rating": 4.5,
    },
    "Martabak": {
      "desc": "Martabak manis coklat kacang + keju.",
      "price": "28.000",
      "rating": 4.9,
    },
  };

  @override
  Widget build(BuildContext context) {
    final data = dummyFood[name]!;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(name),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              data["desc"],
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Icon(Icons.star, color: Colors.yellow, size: 28),
                Text(
                  " ${data["rating"]}",
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "Harga: Rp ${data["price"]}",
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {},
                child: const Text(
                  "Pesan Sekarang",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
