import 'package:flutter/material.dart';
import '../services/attendance_service.dart';
import 'attendance_screen.dart';
import 'history_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatelessWidget {
  final String username;

  const DashboardScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    final total = AttendanceService.getAttendance().length;

    final hadir = AttendanceService.getAttendance()
        .where((e) => e.status == "Hadir")
        .length;

    final izin = AttendanceService.getAttendance()
        .where((e) => e.status == "Izin")
        .length;

    final sakit = AttendanceService.getAttendance()
        .where((e) => e.status == "Sakit")
        .length;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(title: const Text("Smart Attendance"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Selamat Datang 👋",
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: statCard(
                    "Hadir",
                    hadir.toString(),
                    Colors.green,
                    Icons.check_circle,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: statCard(
                    "Izin",
                    izin.toString(),
                    Colors.orange,
                    Icons.assignment,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: statCard(
                    "Sakit",
                    sakit.toString(),
                    Colors.red,
                    Icons.local_hospital,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: statCard(
                    "Total",
                    total.toString(),
                    Colors.indigo,
                    Icons.people,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            menuButton(
              context,
              Icons.add_box,
              "Input Absensi",
              Colors.indigo,
              const AttendanceScreen(),
            ),

            const SizedBox(height: 15),

            menuButton(
              context,
              Icons.history,
              "Riwayat Absensi",
              Colors.green,
              const HistoryScreen(),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text("Logout", style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard(String title, String value, Color color, IconData icon) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  Widget menuButton(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget page,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(title, style: const TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(backgroundColor: color),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }
}
