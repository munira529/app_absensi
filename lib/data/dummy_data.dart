import '../models/attendance_model.dart';

class DummyData {
  static List<Attendance> attendanceList = [
    Attendance(
      id: "1",
      name: "Andi",
      status: "Hadir",
      note: "Masuk tepat waktu",
      dateTime: DateTime(2026, 6, 24, 8, 0),
    ),

    Attendance(
      id: "2",
      name: "Budi",
      status: "Izin",
      note: "Keperluan keluarga",
      dateTime: DateTime(2026, 6, 24, 8, 15),
    ),

    Attendance(
      id: "3",
      name: "Citra",
      status: "Sakit",
      note: "Demam",
      dateTime: DateTime(2026, 6, 24, 9, 0),
    ),
  ];
}
