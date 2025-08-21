import 'package:flutter/material.dart';
import 'plantdetails.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello Mia',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Take care of your plants!',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
                Icon(Icons.shopping_cart, color: Colors.green, size: 40),
              ],
            ),
            SizedBox(height: 20),
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            // Recently Viewed
            Text(
              'Recently Viewed',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  PlantCard(
                    image: 'assets/images/cactus.jpg',
                    title: 'Orchid Cactus',
                  ),
                  PlantCard(
                    image: 'assets/images/newplant.jpg',
                    title: 'Indoor Plant',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Popular Plants
            Text(
              'Popular',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 10,
                children: [
                  PlantCard(
                    image: 'assets/images/peace_lily.jpg',
                    title: 'Peace Lily',
                    price: '\$20',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlantDetailsScreen(),
                        ),
                      );
                    },
                  ),
                  PlantCard(
                    image: 'assets/images/zanzibar_gem.jpg',
                    title: 'Zanzibar Gem',
                    price: '\$25',
                  ),
                  PlantCard(
                    image: 'assets/images/pothos.jpg',
                    title: 'Pothos',
                    price: '\$30',
                  ),
                ],
              ),
            ),
            // Free Shipping Banner
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.green[80],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Free Shipping ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('Above \$50'),
                  SizedBox(width: 10),
                  Image.asset(
                    'assets/images/delivery_scooter.jpg',
                    height: 50,
                    width: 50,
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

class PlantCard extends StatelessWidget {
  final String image;
  final String title;
  final String? price;
  final VoidCallback? onTap;

  PlantCard({required this.image, required this.title, this.price, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, height: 100, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  if (price != null)
                    Text(
                      price!,
                      style: TextStyle(fontSize: 14, color: Colors.green),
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
