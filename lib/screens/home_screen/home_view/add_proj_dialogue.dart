import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';

class AddProjectDialog extends StatefulWidget {
  final Function(String, String, String, DateTime) onAddProject;

  AddProjectDialog({required this.onAddProject});

  @override
  _AddProjectDialogState createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _status = "Pending";
  DateTime? _dueDate;
  final List<String> _statusOptions = ["Pending", "In Progress", "Completed", "On Hold", "Canceled"];

  Future<void> _selectDueDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _dueDate) {
      setState(() {
        _dueDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add New Project",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: themeColor,
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Project Name",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.work, color: themeColor),
                filled: true,
                fillColor: Colors.yellow[50],
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: "Project Description",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.description, color: themeColor),
                filled: true,
                fillColor: Colors.yellow[50],
              ),
            ),
            SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: InputDecoration(
                labelText: "Status",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.assignment_turned_in, color: themeColor),
                filled: true,
                fillColor: Colors.yellow[50],
              ),
              items: _statusOptions.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _status = value!;
                });
              },
            ),
            SizedBox(height: 15),
            GestureDetector(
              onTap: () => _selectDueDate(context),
              child: AbsorbPointer(
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: _dueDate == null
                        ? "Due Date"
                        : "Due Date: ${DateFormat('yyyy-MM-dd').format(_dueDate!)}",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.calendar_today, color: themeColor),
                    filled: true,
                    fillColor: Colors.yellow[50],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: themeColor, fontSize: 16),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    if (_nameController.text.isNotEmpty && _dueDate != null) {
                      widget.onAddProject(
                        _nameController.text,
                        _descriptionController.text,
                        _status,
                        _dueDate!,
                      );
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text("Add", style: TextStyle(fontSize: 16,color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
