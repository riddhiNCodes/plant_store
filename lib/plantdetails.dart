import "package:flutter/material.dart";

class PlantDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant Image and Details
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/peace_lily.jpg',
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Peace Lily',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Icon(Icons.favorite_border),
                          ],
                        ),
                        Text('Type: Small', style: TextStyle(fontSize: 16)),
                        Text(
                          'Category: Indoor Plant',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Price: \$40.00',
                          style: TextStyle(fontSize: 16, color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Plant Conditions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ConditionCard(
                  icon: Icons.lightbulb_outline,
                  value: '37%',
                  label: 'Light',
                  color: Colors.pink,
                ),
                ConditionCard(
                  icon: Icons.water_drop,
                  value: '2',
                  label: 'Water',
                  color: Colors.blue,
                ),
                ConditionCard(
                  icon: Icons.thermostat,
                  value: '25°C',
                  label: 'Temp',
                ),
              ],
            ),
            SizedBox(height: 10),
            // About Plant
            Text(
              'About Peace Lily',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'The peace lily plant is well known for its air-purifying abilities as a houseplant. It\'s great at breaking down and neutralizing toxic gases like carbon. Read More',
              style: TextStyle(fontSize: 12),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {},
              child: Text('Add to Cart'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConditionCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color? color;

  ConditionCard({
    required this.icon,
    required this.value,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, size: 30, color: color),
            Text(
              value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(label, style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
