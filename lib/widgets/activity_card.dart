import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../screen/activity_detail_page.dart'; // 

class ActivityCard extends StatelessWidget {
  final Activity activity;
  const ActivityCard({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => ActivityDetailPage(activity: activity),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                activity.imageUrl, // 
                fit: BoxFit.cover,
                width: double.infinity,
                height: 180,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 100, color: Colors.grey),
              ),
            ),
            ListTile(
              title: Text(
                activity.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.detail),
                  Row(
                    children: [
                      const Icon(Icons.place, size: 16, color: Colors.deepPurple),
                      const SizedBox(width: 4),
                      Text(activity.location),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.date_range, size: 16, color: Colors.deepPurple),
                      const SizedBox(width: 4),
                      Text("${activity.dateTime.day}/${activity.dateTime.month}/${activity.dateTime.year}"),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time, size: 16, color: Colors.deepPurple),
                      const SizedBox(width: 4),
                      Text("${activity.dateTime.hour}:${activity.dateTime.minute.toString().padLeft(2, '0')}"),
                    ],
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
