import 'package:fee_manager/student_login_screen.dart';
import 'package:flutter/material.dart';
 // Import Student Registration Screen
// Import Admin and Staff Login Screens when created
// import 'staff_login.dart';
import 'student_login_screen.dart';
import 'student_home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fee Manager",style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        centerTitle: true,
        //backgroundColor: Colors.white, // Customize the color
        foregroundColor: const Color.fromARGB(255, 0, 60, 255), // Title color
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "        Welcome!\nLog in to continue",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              
              // Student Login Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StudentLoginScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 60, 255),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Log in", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
              SizedBox(height: 15),
              //SizedBox(height: 15),
              
              // Admin Login Button
              /*ElevatedButton(
                onPressed: () {
                  // Navigate to Admin Login Screen
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => AdminLoginScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellowAccent,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Admin", style: TextStyle(fontSize: 18, color: Colors.black)),
              ),
              SizedBox(height: 15),
              
              // Staff Login Button
              ElevatedButton(
                onPressed: () {
                  // Navigate to Staff Login Screen
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => StaffLoginScreen())
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Staff", style: TextStyle(fontSize: 18, color: Colors.black)),
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
