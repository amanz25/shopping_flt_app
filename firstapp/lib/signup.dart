import 'package:flutter/material.dart';
import 'login.dart';
import 'Shared/SocialMediaFooter.dart';
import 'Shared/TransparentAppBar.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: TransparentAppBar(),
      body: SignUpBody(),
    );
  }
}

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      children: [
        const Text(
          'Sign up',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 50.0),
        const SizedBox(
          height: 60,
          child: TextField(
            style: TextStyle(fontSize: 22),
            decoration: InputDecoration(
              labelText: 'Name',
              labelStyle: TextStyle(fontSize: 20),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(
                vertical: 15.0,
                horizontal: 15.0,
              ),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
        const SizedBox(height: 16.0),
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
                'Already have an account?',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(width: 0),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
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
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.0),
              ),
            ),
            child: const Text(
              'SIGN UP',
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
            style: TextStyle(fontSize: 19, color: Colors.black),
          ),
        ),
        const SizedBox(height: 24.0),
        SocialMediaFooter(onFacebookTap: () {}, onGoogleTap: () {}),
      ],
    );
  }
}
