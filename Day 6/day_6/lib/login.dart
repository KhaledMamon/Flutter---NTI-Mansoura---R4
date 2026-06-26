import 'package:day_6/sign_up.dart';
import 'package:day_6/textfeld.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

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
              'Create account',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              'Join NOVA today',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            Row(
              children: [
                Expanded(
                  child: Textfeld(title: 'Frist name', hint: 'khaled'),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Textfeld(title: 'Last name', hint: 'Gamal'),
                ),
              ],
            ),
            Textfeld(title: 'Email', hint: 'Khaled@example.com'),
            Textfeld(title: 'Password', hint: '***************'),
            Textfeld(title: 'Confirm Password', hint: '***************'),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                elevation: 1,
                fixedSize: Size(500, 50),
                backgroundColor: Color(0xff2563EB),
              ),

              child: Text(
                'Create Account',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? '),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUp()),
                    );
                  },
                  child: Text(
                    'Sign in',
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
