import 'package:day_6/home.dart';
import 'package:day_6/textfeld.dart';
import 'package:flutter/material.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            Row(
              spacing: 10,
              children: [
                Image.asset('images/logo.png'),
                Text(
                  'NOVA',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'Sign in',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back to NOVA',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            Textfeld(title: 'Username or Email', hint: 'Emails'),
            Textfeld(title: 'Password', hint: '***************'),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                elevation: 1,
                fixedSize: Size(500, 50),
                backgroundColor: Color(0xff2563EB),
              ),

              child: Text('Sign In', style: TextStyle(color: Colors.white)),
            ),
            SizedBox(height: 25),
            Row(
              children: [
                Expanded(child: Divider()),
                Text('     OR CONTINUE WITH     '),
                Expanded(child: Divider()),
              ],
            ),
            SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  child: Text(
                    'Create account',
                    style: TextStyle(color: Color(0xff2563EB)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
