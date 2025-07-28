import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'student_home_screen.dart';

class StudentLoginScreen extends StatefulWidget {
  @override
  _StudentLoginScreenState createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String classNo = '';
  String password = '';
  String msg = '';

  /*void _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      
      // Construct the request body
      Map<String, String> requestBody = {
        'class_no': classNo,
        'password': password,
      };

      try {
        // Send POST request to your Django backend
        final response = await http.post(
          Uri.parse('http://10.0.2.2:8000/student-login/'), // Replace with your Django endpoint
          headers: {
            'Content-Type': 'application/json',
          },
          body: json.encode(requestBody),
        );
        final responseData = json.decode(response.body);
        // Check if the response is successful
        if (response.statusCode == 200) {
          setState(() {
            msg = ""; // If successful, show a success message
          });
          print('Login successful');
          try {
            Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => StudentHomeScreen()),
            );
          } catch (error) {
            print('Error during navigation: $error');
          }
          // Navigate to the next screen if needed
        } else {
          // If failure, show the error message
          /*final responseData = json.decode(response.body);
          print(responseData['message']);*/
          setState(() {
            msg = responseData['message']; // Show backend error message
          });
        }
      } catch (error) {
        //print('Error during login: $error');
        setState(() {
          msg = "Error during login. Please try again."; // Handle network errors
        });
      }
    }
  }*/

  void _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      
      // Construct the request body
      Map<String, String> requestBody = {
        'class_no': classNo,
        'password': password,
      };

      try {
        // Send POST request to your Django backend
        final response = await http.post(
          Uri.parse('http://10.0.2.2:8000/student-login/'), // Replace with your Django endpoint
          headers: {
            'Content-Type': 'application/json',
          },
          body: json.encode(requestBody),
        );
        final responseData = json.decode(response.body);
        // Check if the response is successful
        if (response.statusCode == 200) {
          setState(() {
            msg = ""; // If successful, show a success message
          });
          print('Login successful');
          try {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => StudentHomeScreen(classNo: classNo),
              ),
            );
          } catch (error) {
            print('Error during navigation: $error');
          }
        } else {
          // If failure, show the error message
          setState(() {
            msg = responseData['message']; // Show backend error message
          });
        }
      } catch (error) {
        setState(() {
          msg = "Error during login. Please try again."; // Handle network errors
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Show error/success message
                if (msg.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      msg,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Class Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                      
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Please enter your class number';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    classNo = value!;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    password = value!;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 60, 255),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text(
                      'Log in',
                      style: TextStyle(color: Colors.white, fontSize: 19),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    // Handle forgot password logic
                  },
                  child: const Text('Forgot password?',style: TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 16),),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
/*import 'package:flutter/material.dart';

class StudentLoginScreen extends StatefulWidget {
  @override
  _StudentLoginScreenState createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String classNo = '';
  String password = '';

  void _login() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      // Handle login logic here
      print('Logging in with Class No: $classNo, Password: $password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student Login",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Class No',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter your class number';
                  }
                  return null;
                },
                onSaved: (value) {
                  classNo = value!;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                ),
                obscureText: true,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter your password';
                  }
                  return null;
                },
                onSaved: (value) {
                  password = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Log in'),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/