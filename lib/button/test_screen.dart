
import 'package:dell/button/ForgotPasswordScreen/advanced_forgot_password_screen.dart';
import 'package:dell/button/ForgotPasswordScreen/basic_forgot_password_screen.dart';
import 'package:dell/button/googleSigninButton/advanced_google_signIn_button.dart';
import 'package:dell/button/googleSigninButton/basic_google_signin_button.dart';
import 'package:dell/button/loginButton/advanced_login_button.dart';
import 'package:dell/button/loginButton/login_button.dart';
import 'package:dell/button/registerButton/advanced_register_button.dart';
import 'package:dell/button/registerButton/register_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [

              const SizedBox(
                height: 120,
              ),

              const Text(
                "Welcome to Test Screen",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.green,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // Basic Login Button
              LoginButton(
                  onPressed: () {},
                text: "Login",
              ),

              const SizedBox(
                height: 20,
              ),

              // Advanced login button with gradient
              AdvancedLoginButton(
                onPressed: () {
                  // Handle login
                },
                text: 'Login',
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // Basic Login Button
              RegisterButton(
                onPressed: () {},
                text: "Register",
              ),

              const SizedBox(
                height: 20,
              ),

              // Advanced login button with gradient
              AdvancedRegisterButton(
                onPressed: () {
                  // Handle login
                },
                text: 'Register',
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              BasicGoogleSigninButton(
                onSuccess: (UserCredential userCredential) {
                  // Handle successful sign-in
                  if (kDebugMode) {
                    print('User signed in: ${userCredential.user?.displayName}');
                  }
                  Navigator.pushReplacementNamed(context, '/home');
                },
                onError: (String error) {
                  // Handle error
                  if (kDebugMode) {
                    print('Error: $error');
                  }
                },
              ),

              const SizedBox(
                height: 20,
              ),

              AdvancedGoogleSignInButton(
                buttonText: 'Sign Up',
                buttonColor: Colors.white,
                textColor: Colors.black87,
                borderRadius: BorderRadius.circular(12),
                buttonHeight: 56,
                showLoadingIndicator: true,
                onSuccess: (UserCredential credential) {
                  // Handle success
                  Navigator.pushReplacementNamed(context, '/dashboard');
                },
                onError: (String error) {
                  // Handle error
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Sign In Error'),
                      content: Text(error),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                onCancel: () {
                  // User canceled the sign-in
                  if (kDebugMode) {
                    print('User canceled Google sign-in');
                  }
                },
              ),

              const SizedBox(
                height: 20,
              ),

              // In your login screen or wherever you want to trigger the forgot password flow
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BasicForgotPasswordScreen(),
                    ),
                  );
                },
                child: const Text('Forgot Password?'),
              ),

              const SizedBox(
                height: 20,
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AdvancedForgotPasswordScreen()),
                  );
                },
                child: Text('Forgot Password?'),
              )

            ],
          ),
        ),
      ),
    );
  }
}
