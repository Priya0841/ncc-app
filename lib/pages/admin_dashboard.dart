import 'package:flutter/material.dart';
import 'admin_approval_page.dart';

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Center(
        child: ElevatedButton(
          child: Text('Approve Users'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AdminApprovalPage()),
            );
          },
        ),
      ),
    );
  }
}
