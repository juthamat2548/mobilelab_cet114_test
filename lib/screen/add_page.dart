import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../models/activity_type.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _titleCtrl = TextEditingController();
  final _detailCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _imageCtrl = TextEditingController(); // 

  ActivityType _type = ActivityType.academic;
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่มกิจกรรมใหม่")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // 
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: "ชื่อกิจกรรม"),
            ),
            TextField(
              controller: _detailCtrl,
              decoration: const InputDecoration(labelText: "รายละเอียด"),
            ),
            TextField(
              controller: _locationCtrl,
              decoration: const InputDecoration(labelText: "สถานที่"),
            ),
            TextField(
              controller: _imageCtrl,
              decoration: const InputDecoration(labelText: "ลิงก์รูปภาพ (URL)"),
            ),

            // 
            DropdownButtonFormField<ActivityType>(
              value: _type,
              items: ActivityType.values
                  .where((t) => t != ActivityType.all)
                  .map((t) {
                return DropdownMenuItem(value: t, child: Text(t.label));
              }).toList(),
              onChanged: (v) => setState(() => _type = v!),
              decoration: const InputDecoration(labelText: "ประเภทกิจกรรม"),
            ),

            const SizedBox(height: 10),

            // 
            Row(
              children: [
                Expanded(
                  child: Text("วันที่: ${_date.day}/${_date.month}/${_date.year}"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) setState(() => _date = picked);
                  },
                  child: const Text("เลือกวันที่"),
                ),
              ],
            ),

            // 
            Row(
              children: [
                Expanded(
                  child: Text("เวลา: ${_time.format(context)}"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: _time,
                    );
                    if (picked != null) setState(() => _time = picked);
                  },
                  child: const Text("เลือกเวลา"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              onPressed: () {
                final newAct = Activity(
                  title: _titleCtrl.text,
                  detail: _detailCtrl.text,
                  imageUrl: _imageCtrl.text, // 
                  location: _locationCtrl.text,
                  type: _type,
                  dateTime: DateTime(
                    _date.year,
                    _date.month,
                    _date.day,
                    _time.hour,
                    _time.minute,
                  ),
                );
                Navigator.pop(context, newAct);
              },
              label: const Text("บันทึกกิจกรรม"),
            ),
          ],
        ),
      ),
    );
  }
}
