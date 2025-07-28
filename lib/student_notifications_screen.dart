import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class StudentNotificationsScreen extends StatefulWidget {
  final String classNo; // Pass the student's class number

  const StudentNotificationsScreen({super.key, required this.classNo});

  @override
  _StudentNotificationsScreenState createState() => _StudentNotificationsScreenState();
}

class _StudentNotificationsScreenState extends State<StudentNotificationsScreen> {
  List<dynamic> notifications = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    final url = Uri.parse("http://10.0.2.2:8000/student-notifications/${widget.classNo}/");

    try {
      final response = await http.get(url);
      final data = json.decode(response.body);

      if (data["status"] == "success") {
        setState(() {
          notifications = data["notifications"];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        print("Error fetching notifications: ${data['message']}");
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notifications")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : notifications.isEmpty
              ? Center(child: Text("No notifications available"))
              : ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) { 
                    final notification = notifications[index];
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        title: Text(notification["title"], style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(notification["message"]),
                        trailing: Text(notification["created_at"]),
                      ),
                    );
                  },
                ),
    );
  }
}