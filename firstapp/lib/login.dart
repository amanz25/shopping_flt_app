import 'package:flutter/material.dart';
import 'Shared/SocialMediaFooter.dart';
import 'ForgotPassword.dart';
import 'Shared/TransparentAppBar.dart';
import 'VisualSearch.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(appBar: TransparentAppBar(), body: LoginBody());
  }
}

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      children: [
        const Text(
          'Login',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 90.0),
        const SizedBox(
          height: 60,
          child: TextField(
            style: TextStyle(fontSize: 22),
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle: TextStyle(fontSize: 20),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(
                vertical: 15.0,
                horizontal: 15.0,
              ),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
        ),
        const SizedBox(height: 16.0),
        const SizedBox(
          height: 60,
          child: TextField(
            style: TextStyle(fontSize: 22),
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle: TextStyle(fontSize: 20),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(
                vertical: 15.0,
                horizontal: 15.0,
              ),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            obscureText: true,
          ),
        ),
        const SizedBox(height: 20.0),
        SizedBox(
          height: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Forgot your password?',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(width: 0),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ForgotPassword(),
                  ),
                ),
                icon: const Icon(Icons.arrow_forward, color: Colors.red),
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const VisualSearch()),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.0),
              ),
            ),
            child: const Text(
              'Login',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 100.0),
        const Center(
          child: Text(
            'or signup with social account',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 24.0),
        SocialMediaFooter(onFacebookTap: () {}, onGoogleTap: () {}),
      ],
    );
  }
}
