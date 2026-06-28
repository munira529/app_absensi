import '../models/attendance_model.dart';

class AttendanceService {
  static final List<Attendance> _attendanceList = [];

  static List<Attendance> getAttendance() {
    return _attendanceList;
  }

  static void addAttendance(Attendance attendance) {
    _attendanceList.add(attendance);
  }

  static void deleteAttendance(int index) {
    _attendanceList.removeAt(index);
  }

  static void deleteAll() {
    _attendanceList.clear();
  }

  static int totalAttendance() {
    return _attendanceList.length;
  }

  static int totalPresent() {
    return _attendanceList.where((e) => e.status == "Hadir").length;
  }

  static int totalPermission() {
    return _attendanceList.where((e) => e.status == "Izin").length;
  }

  static int totalSick() {
    return _attendanceList.where((e) => e.status == "Sakit").length;
  }
}
