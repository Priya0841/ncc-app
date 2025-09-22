import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? error;
  bool loading = false;

  Future<void> handleLogin() async {
    setState(() => loading = true);
    String? role = await AuthService().signIn(
      emailController.text.trim(), 
      passwordController.text.trim(),
    );
    setState(() => loading = false);

    if (role == 'admin') {
      Navigator.pushReplacementNamed(context, '/adminDashboard');
    } else if (role == 'cadet') {
      Navigator.pushReplacementNamed(context, '/cadetDashboard');
    } else {
      setState(() => error = role ?? 'Login failed');
    }
  }

  Future<void> handleGoogleLogin() async {
    setState(() => loading = true);
    String? result = await AuthService().signInWithGoogle();
    setState(() => loading = false);

    if (result == 'admin') {
      Navigator.pushReplacementNamed(context, '/adminDashboard');
    } else if (result == 'cadet') {
      Navigator.pushReplacementNamed(context, '/cadetDashboard');
    } else {
      setState(() => error = result);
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
                TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email')),
                TextField(controller: passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
                if (error != null) Text(error!, style: TextStyle(color: Colors.red)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: loading ? null : handleLogin, 
                  child: loading ? CircularProgressIndicator() : Text('Login'),
                ),
                SizedBox(height: 20),
                // Google Sign-In button
                ElevatedButton.icon(
                  icon: Icon(Icons.login, size: 24), // Replace with Google logo asset if you have
                  label: Text('Sign in with Google'),
                  onPressed: loading ? null : handleGoogleLogin,
                ),
                SizedBox(height: 20),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/register'), 
                  child: Text('Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
