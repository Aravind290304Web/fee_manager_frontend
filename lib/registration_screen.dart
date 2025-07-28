import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String username = '';
  String password = '';
  String firstName = '';
  String lastName = '';
  String email = '';
  String phoneNumber = '';
  String dateOfBirth = '';
  String address = '';
  String classNumber = '';
  String course = '';
  String semester = '';

  // Updated course list
  List<String> courses = [
    'Computer Science', 'Physics', 'Mathematics', 'Chemistry', 'BCom', 'BVoc', 'BBA'
  ];
  
  List<String> semesters = ['1', '2', '3', '4', '5', '6'];

  String? selectedCourse;
  String? selectedSemester;

  // Function to submit registration form
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      print('Form submitted with data:');
      print('Username: $username, Course: $course, Semester: $semester, ClassNo: $classNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Registration", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                decoration: const InputDecoration(labelText: 'Username'),
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter a username' : null,
                onSaved: (value) => username = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter a password' : null,
                onSaved: (value) => password = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'First Name'),
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your first name' : null,
                onSaved: (value) => firstName = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Last Name'),
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your last name' : null,
                onSaved: (value) => lastName = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your email' : null,
                onSaved: (value) => email = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your phone number' : null,
                onSaved: (value) => phoneNumber = value!,
              ),
              /*TextFormField(
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your address' : null,
                onSaved: (value) => address = value!,
              ),*/
              TextFormField(
                decoration: const InputDecoration(labelText: 'Class Number'),
                validator: (value) => (value?.isEmpty ?? true) ? 'Please enter your class number' : null,
                onSaved: (value) => classNumber = value!,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Course'),
                value: selectedCourse,
                items: courses.map((course) {
                  return DropdownMenuItem<String>(
                    value: course,
                    child: Text(course),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                    course = value ?? '';
                  });
                },
                validator: (value) => (value == null || value.isEmpty) ? 'Please select your course' : null,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Semester'),
                value: selectedSemester,
                items: semesters.map((semester) {
                  return DropdownMenuItem<String>(
                    value: semester,
                    child: Text(semester),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedSemester = value;
                    semester = value ?? '';
                  });
                },
                validator: (value) => (value == null || value.isEmpty) ? 'Please select your semester' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

