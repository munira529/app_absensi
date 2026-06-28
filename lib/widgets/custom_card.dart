import 'package:flutter/material.dart';
import '../models/attendance_model.dart';

class AttendanceCard extends StatelessWidget {
  final Attendance attendance;
  final VoidCallback onDelete;

  const AttendanceCard({
    super.key,
    required this.attendance,
    required this.onDelete,
  });

  Color getStatusColor() {
    switch (attendance.status) {
      case "Hadir":
        return Colors.green;

      case "Izin":
        return Colors.orange;

      case "Sakit":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: getStatusColor(),
          child: Text(attendance.name[0].toUpperCase()),
        ),

        title: Text(attendance.name),

        subtitle: Text(
          "${attendance.status}\n${attendance.formattedDate} ${attendance.formattedTime}",
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
