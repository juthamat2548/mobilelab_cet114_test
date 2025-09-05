import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;
  const ActivityDetailPage({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(activity.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 
            Image.network(
              activity.imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 220,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image,
                      size: 120, color: Colors.grey),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.title,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(activity.detail, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.place, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Text(activity.location,
                          style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.date_range, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Text(
                        "${activity.dateTime.day}/${activity.dateTime.month}/${activity.dateTime.year}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Text(
                        "${activity.dateTime.hour}:${activity.dateTime.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(fontSize: 16),
                      ),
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
