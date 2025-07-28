import 'package:flutter/material.dart';
import 'student_notifications_screen.dart';
import 'pay_fee_screen.dart';
import 'receipts_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  final String classNo;

  StudentHomeScreen({required this.classNo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome!', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // Handle logout logic
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Home",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to payment screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PayFeeScreen(classNo: classNo), // Pass classNo to the PayFeeScreen
                    ),
                  );
                },
                child: Text("Pay Fee", style: TextStyle(fontSize: 20),),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildCard(Icons.payment, "Receipts", () {
                    // Navigate to fee details screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReceiptScreen(classNo: classNo),
                      ),
                    );
                  }),
                  _buildCard(Icons.notifications, "Notifications", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudentNotificationsScreen(classNo: classNo),
                      ),
                    );
                  }),
                  _buildCard(Icons.history, "Payment History", () {
                    // Navigate to payment history screen
                  }),
                  _buildCard(Icons.help, "Help & Support", () {
                    // Navigate to help screen
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blueAccent),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
/*import 'package:flutter/material.dart';
import 'student_notifications_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  //final String studentName;
  final String classNo;
  //const StudentHomeScreen({super.key, required this.studentName});

  StudentHomeScreen({required this.classNo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome!', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // Handle logout logic
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Home",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildCard(Icons.payment, "Fee Details", () {
                    // Navigate to fee details screen
                  }),
                  _buildCard(Icons.notifications, "Notifications", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudentNotificationsScreen(classNo: classNo), // Pass actual class number
                      ),
                    );
                  }),
                  _buildCard(Icons.history, "Payment History", () {
                    // Navigate to payment history screen
                  }),
                  _buildCard(Icons.help, "Help & Support", () {
                    // Navigate to help screen
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blueAccent),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}*/
/*import 'package:flutter/material.dart';

class StudentHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: Text(
          "Dashboard",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.person, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildCard("Fee Details", Icons.receipt_long),
            _buildCard("Payment History", Icons.history),
            _buildCard("Notifications", Icons.email),
            _buildCard("Profile", Icons.account_circle),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add navigation to payment screen here
        },
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.payment, color: Colors.white),
      ),
    );
  }

  Widget _buildCard(String title, IconData icon) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.blueGrey),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}*/

