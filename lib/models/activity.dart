import 'activity_type.dart';

class Activity {
  final String title;
  final String detail;
  final String imageUrl;   // 
  final String location;
  final ActivityType type;
  final DateTime dateTime;

  Activity({
    required this.title,
    required this.detail,
    required this.imageUrl,
    required this.location,
    required this.type,
    required this.dateTime,
  });
}
