import 'package:flutter/material.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Service Screen'),
        actions: [
          InkWell(
            onTap: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: Icon(Icons.logout, color: Colors.red),
          ),
        ],
      ),
      body: Center(
        child: Text('Welcome to the Service Screen!'),
      ),
    );
  }
}