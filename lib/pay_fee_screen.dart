import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PayFeeScreen extends StatefulWidget {
  final String classNo;

  PayFeeScreen({required this.classNo});

  @override
  _PayFeeScreenState createState() => _PayFeeScreenState();
}

class _PayFeeScreenState extends State<PayFeeScreen> {
  double? feeAmount;
  double? fineAmount;
  double? totalAmount;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchFeeAmount();
  }

  Future<void> fetchFeeAmount() async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:8000/get-fee-amount/'),
      body: {'class_no': widget.classNo},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        feeAmount = double.parse(data['fee_amount'].toString());
        fineAmount = double.parse(data['fine_amount'].toString());
        totalAmount = double.parse(data['total_amount'].toString());
        isLoading = false;
      });
    } else {
      // Handle error
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch fee details')),
      );
    }
  }

  Future<void> makePayment() async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:8000/make-payment/'),
      body: {'class_no': widget.classNo},
    );
    print(response.body);
    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Payment recorded successfully!')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Payment failed. Try again!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pay Fees")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Fee Amount: ₹${feeAmount?.toStringAsFixed(2) ?? ''}",
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Fine Amount: ₹${fineAmount?.toStringAsFixed(2) ?? ''}",
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Total Amount: ₹${totalAmount?.toStringAsFixed(2) ?? ''}",
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: makePayment,
                      child: Text("Pay ₹${totalAmount?.toStringAsFixed(2) ?? ''}"),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                        textStyle: TextStyle(fontSize: 18),
                        backgroundColor: const Color.fromARGB(255, 0, 60, 255),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}