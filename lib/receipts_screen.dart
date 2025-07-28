import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ReceiptScreen extends StatefulWidget {
  final String classNo;

  ReceiptScreen({required this.classNo});

  @override
  _ReceiptScreenState createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  Map<String, dynamic> receiptData = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchReceiptData();
  }

  // Function to fetch receipt data from the backend
  Future<void> _fetchReceiptData() async {
    final response = await http.get(
      Uri.parse("http://10.0.2.2:8000/get-receipt/${widget.classNo}"),
      
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        receiptData = data['receipt'];
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      // Show error message
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch receipt.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Receipt'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : receiptData.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Receipt Number: ${receiptData['receipt_number']}',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text('Student Name: ${receiptData['student_name']}'),
                      Text('Class No: ${receiptData['class_no']}'),
                      Text('Course: ${receiptData['course_name']}'),
                      Text('Semester: ${receiptData['semester']}'),
                      Text('Amount Paid: ₹${receiptData['amount_paid']}'),
                      Text('Fine: ₹${receiptData['fine_amount']}'),
                      Text('Total: ₹${receiptData['total_amount']}'),
                      Text('Payment Date: ${receiptData['payment_date']}'),
                    ],
                  ),
                )
              : Center(child: Text('No receipt available')),
    );
  }
}