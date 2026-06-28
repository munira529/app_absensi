class Attendance {
  final String id;
  final String name;
  final String status;
  final String note;
  final DateTime dateTime;

  Attendance({
    required this.id,
    required this.name,
    required this.status,
    required this.note,
    required this.dateTime,
  });

  String get formattedDate {
    return "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
  }

  String get formattedTime {
    return "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }
}
