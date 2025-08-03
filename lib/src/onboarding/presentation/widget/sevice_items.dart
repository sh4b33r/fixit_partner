import 'package:flutter/material.dart';

void showSeeAllPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: SizedBox(
            width: 340,
            height: 500,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Upcoming Services',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('See Less', style: TextStyle(color: Colors.blue)),
                      ),
                    ],
                  ),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      children: const [
                        ServiceItem(title: 'Carpenter'),
                        ServiceItem(title: 'Couriers'),
                        ServiceItem(title: 'Chefs'),
                        ServiceItem(title: 'Drivers'),
                        ServiceItem(title: 'House Ceiling'),
                        ServiceItem(title: 'Plumber'),
                        ServiceItem(title: 'Painting'),
                        ServiceItem(title: 'Repair'),
                        ServiceItem(title: 'Technicians'),
                        ServiceItem(title: 'Tiles\replacement'),
                        ServiceItem(title: 'Unisex Salon'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


  class ServiceItem extends StatelessWidget {
  final String title;

  const ServiceItem({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey[300],
          // Replace with actual image if available
          child: Icon(Icons.image, size: 24, color: Colors.grey[700]),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
