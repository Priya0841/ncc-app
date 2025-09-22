import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String role = 'cadet';
  String? error;
  bool loading = false;

  Future<void> handleRegister() async {
    setState(() => loading = true);
    String? err = await AuthService().register(
      emailController.text.trim(),
      passwordController.text.trim(),
      role,
      nameController.text.trim(),
    );
    setState(() => loading = false);

    if (err == null) {
      // Registration successful, go back to login page
      Navigator.pop(context);
    } else {
      // Show error message
      setState(() => error = err);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameController, decoration: InputDecoration(labelText: 'Name')),
                TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
                TextField(controller: passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
                DropdownButton<String>(
                  value: role,
                  items: ['admin', 'cadet'].map((v) =>
                    DropdownMenuItem(child: Text(v[0].toUpperCase() + v.substring(1)), value: v)
                  ).toList(),
                  onChanged: (v) => setState(() => role = v!),
                ),
                if (error != null) Text(error!, style: TextStyle(color: Colors.red)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: loading ? null : handleRegister,
                  child: loading ? CircularProgressIndicator() : Text('Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
