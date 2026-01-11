import 'package:flutter/material.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';

class TaskDetailScreen extends StatefulWidget {
  final String taskName;

  TaskDetailScreen({required this.taskName});

  @override
  _TaskDetailScreenState createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final TextEditingController _topicController = TextEditingController();
  final TextEditingController _ticketController = TextEditingController();
  final List<String> _peopleList = ["John", "Alice", "Bob", "Charlie"];
  String _assignedPerson = "John";

  // To hold topics added to the task
  List<String> _topics = [];
  List<String> _tickets = [];

  void _addTopic() {
    if (_topicController.text.isNotEmpty) {
      setState(() {
        _topics.add(_topicController.text);
        _topicController.clear();
      });
    }
  }

  void _addTicket() {
    if (_ticketController.text.isNotEmpty) {
      setState(() {
        _tickets.add(_ticketController.text);
        _ticketController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Screen'),
        backgroundColor: themeColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
           

            // Add Topics Section
            Text(
              "Add Topics",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _topicController,
              decoration: InputDecoration(
                labelText: 'Enter a topic',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.yellow[50],
                prefixIcon: Icon(Icons.topic, color: themeColor),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addTopic,
              style: ElevatedButton.styleFrom(backgroundColor: themeColor),
              child: Text('Add Topic',style: TextStyle(color: Colors.black),),
            ),
            SizedBox(height: 15),

            // Display Added Topics
            Text(
              "Topics Added",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            for (var topic in _topics)
              Card(
                margin: EdgeInsets.symmetric(vertical: 5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 3,
                color: Colors.yellow[50],
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 10),
                      Text(topic, style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ),
            SizedBox(height: 20),

            // Add Ticket Section
            Text(
              "Assign Tickets",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _ticketController,
              decoration: InputDecoration(
                labelText: 'Enter a ticket',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.yellow[50],
                prefixIcon: Icon(Icons.assignment, color: themeColor),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addTicket,
              style: ElevatedButton.styleFrom(backgroundColor: themeColor),
              child: Text('Add Ticket'),
            ),
            SizedBox(height: 15),

            // Display Added Tickets
            Text(
              "Tickets Assigned",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            for (var ticket in _tickets)
              Card(
                margin: EdgeInsets.symmetric(vertical: 5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 3,
                color: Colors.yellow[50],
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(Icons.assignment_turned_in, color: Colors.orange),
                      SizedBox(width: 10),
                      Text(ticket, style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ),
            SizedBox(height: 20),

            // Assign Person to Ticket Section
            Text(
              "Assign Ticket To Person",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _assignedPerson,
              decoration: InputDecoration(
                labelText: 'Assign to',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.yellow[50],
                prefixIcon: Icon(Icons.person, color: themeColor),
              ),
              items: _peopleList.map((person) {
                return DropdownMenuItem(
                  value: person,
                  child: Text(person),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _assignedPerson = value!;
                });
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Implement the action you want for the floating button
        },
        backgroundColor: themeColor,
        child: Icon(Icons.save),
      ),
    );
  }
}
