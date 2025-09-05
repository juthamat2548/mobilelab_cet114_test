import 'package:flutter/material.dart';

enum ActivityType {
  all,
  academic,
  sport,
  volunteer,
  social,
}

extension ActivityTypeExt on ActivityType {
  /// 
  String get label {
    switch (this) {
      case ActivityType.academic:
        return "วิชาการ";
      case ActivityType.sport:
        return "กีฬา";
      case ActivityType.volunteer:
        return "จิตอาสา";
      case ActivityType.social:
        return "สังคม";
      case ActivityType.all:
      default:
        return "ทั้งหมด";
    }
  }

  /// 
  IconData get icon {
    switch (this) {
      case ActivityType.academic:
        return Icons.school;
      case ActivityType.sport:
        return Icons.sports_soccer;
      case ActivityType.volunteer:
        return Icons.volunteer_activism;
      case ActivityType.social:
        return Icons.group;
      case ActivityType.all:
      default:
        return Icons.apps;
    }
  }
}
