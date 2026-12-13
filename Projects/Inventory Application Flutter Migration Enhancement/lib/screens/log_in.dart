/// Login Screen - the unauthenticated entry point. Collects email and password,
/// signs the user in via [AuthService.signInWithEmailPassword], and can send a
/// password-reset link via [AuthService.resetPassword]. Links to [RegisterScreen]
/// for new users.
///
/// - [login]         -> attempts sign-in and shows a snackbar message on error
/// - [resetPassword] -> sends a reset link for the entered email
library;

import 'package:flutter/material.dart';
import 'package:flutter_inventory/screens/register_screen.dart';
import '../auth/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // get auth service
  final authService = AuthService();

  // text controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // login button pressed
  void login() async {
    // prepare data
    final email = _emailController.text;
    final password = _passwordController.text;

    // attempt login
    try {
      await authService.signInWithEmailPassword(email, password);
    }
    // catch login errors
    catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  // forgot password
  void resetPassword() async {
    final email = _emailController.text;

    // attempt to send reset link
    try {
      await authService.resetPassword(email);
    }
    // catch reset errors
    catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  // Build UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 200),
        children: [
          // homepage image
          Image.asset(
            'assets/images/warehouse.png',
            width: 200,
            height: 200,
            fit: BoxFit.contain,
          ),
          Text(
            'Welcome',
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(
            'Login to your account',
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(fontSize: 14),
          ),

          // padding
          const SizedBox(height: 24),

          // email entry text box
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 300,
              child: TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),
          ),

          // padding
          const SizedBox(height: 12),

          // password entry text box
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 300,
              child: TextField(
                obscureText: true,
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),
          ),

          // padding
          const SizedBox(height: 12),

          // forgot password button sends a reset link to email entered
          // if the account exists
          GestureDetector(
            onTap: resetPassword,
            child: const Center(child: Text("Forgot password?")),
          ),

          // padding
          const SizedBox(height: 8),

          // button to submit log in request
          Align(
            alignment: Alignment.center,
            child: ElevatedButton(
              onPressed: login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF20169A),
                foregroundColor: Colors.white,
                fixedSize: const Size(300, 30),
              ),
              child: const Text("Login"),
            ),
          ),

          // padding
          const SizedBox(height: 36),

          // direct to register page to sign up
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RegisterScreen()),
            ),
            child: const Center(
              child: Text.rich(
                TextSpan(
                  text: "Don't have an account? ",
                  children: <TextSpan>[
                    TextSpan(
                      text: "Register",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
