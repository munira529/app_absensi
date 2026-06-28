import 'package:flutter/material.dart';
import '../models/attendance_model.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  static List<Attendance> attendances = [];

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final nameController = TextEditingController();

  String selectedStatus = "Hadir";

  void saveAttendance() {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Nama wajib diisi")));
      return;
    }

    Attendance attendance = Attendance(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      status: selectedStatus,
      dateTime: DateTime.now(),
      note: '',
    );

    AttendanceScreen.attendances.add(attendance);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Absensi berhasil disimpan")));

    nameController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Absensi")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nama",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField(
              value: selectedStatus,
              items: const [
                DropdownMenuItem(value: "Hadir", child: Text("Hadir")),
                DropdownMenuItem(value: "Izin", child: Text("Izin")),
                DropdownMenuItem(value: "Sakit", child: Text("Sakit")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedStatus = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveAttendance,
                child: const Text("Simpan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
