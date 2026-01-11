import 'package:flutter/material.dart';
import 'package:product_management/utils/common_widgets/colors_used/colors_used.dart';

import 'package:flutter/material.dart';

class TaskTicketListScreen extends StatefulWidget {
  @override
  _TaskTicketListScreenState createState() => _TaskTicketListScreenState();
}

class _TaskTicketListScreenState extends State<TaskTicketListScreen> {
  // Sample Data for Tasks and Tickets
  final List<Map<String, dynamic>> tasks = [
    {
      'taskName': 'Design Website',
      'status': 'In Progress', // Added status
      'tickets': [
        {'ticket': 'UI Mockup', 'assignedTo': 'John'},
        {'ticket': 'Database Schema', 'assignedTo': 'Alice'},
        {'ticket': 'Landing Page', 'assignedTo': 'Bob'},
      ],
    },
    {
      'taskName': 'Develop Backend',
      'status': 'Completed', // Added status
      'tickets': [
        {'ticket': 'API Development', 'assignedTo': 'Charlie'},
        {'ticket': 'Database Setup', 'assignedTo': 'Alice'},
      ],
    },
    {
      'taskName': 'Test Application',
      'status': 'Pending', // Added status
      'tickets': [
        {'ticket': 'UI Testing', 'assignedTo': 'John'},
        {'ticket': 'API Testing', 'assignedTo': 'Bob'},
        {'ticket': 'Performance Testing', 'assignedTo': 'Charlie'},
      ],
    },
  ];

  // Method to get color based on task status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.orange;
      case 'Completed':
        return Colors.green;
      case 'Pending':
        return Colors.red;
      case 'On Hold':
        return Colors.grey;
      case 'Canceled':
        return Colors.black45;
      default:
        return themeColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks and Tickets'),
        backgroundColor: themeColor,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, taskIndex) {
          var task = tasks[taskIndex];
          return Card(
            elevation: 5,
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ExpansionTile(
              leading: Icon(Icons.task, color: themeColor),
              title: Text(
                task['taskName'],
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: themeColor,
                ),
              ),
              // subtitle: Chip(
              //   label: Text(
              //     task['status'],
              //     style: TextStyle(color: Colors.white),
              //   ),
              //   backgroundColor: _getStatusColor(task['status']),
              // ),
              children: [
                for (var ticket in task['tickets'])
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    leading: Icon(Icons.assignment, color: Colors.green),
                    title: Text(ticket['ticket']),
                    subtitle: Text('Assigned to: ${ticket['assignedTo']}'),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Add functionality to add new ticket or modify task details
                    },
                    icon: Icon(Icons.add, color: Colors.white),
                    label: Text('Add New Ticket'),
                    style: ElevatedButton.styleFrom(backgroundColor: themeColor),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
