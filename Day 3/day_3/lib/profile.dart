import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios_new),
        title: const Text(
          'Profile',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        actions: [Icon(Icons.settings), SizedBox(width: 15)],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 40),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 40),

                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage('assets/1.jpg'),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 13,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.camera_alt_outlined,
                            // color: Colors.green,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sabrina Aryan",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "SabrinaAry208@gmail.com",
                        style: TextStyle(fontSize: 15),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20),
              IconBar('Favorites', ico: Icons.favorite_border),
              IconBar('Downloads', ico: Icons.download),
              Divider(indent: 30, endIndent: 30, color: Colors.black),

              IconBar('Languages', ico: Icons.language),
              IconBar('Location', ico: Icons.location_on),
              IconBar('Subscriptions', ico: Icons.favorite_border),
              IconBar('Display', ico: Icons.display_settings),
              Divider(indent: 30, endIndent: 30, color: Colors.black),

              IconBar('Clear Cache', ico: Icons.delete_outline),
              IconBar('Clear History', ico: Icons.history),
              IconBar('Log Out', ico: Icons.logout_outlined),
              Divider(indent: 30, endIndent: 30, color: Colors.black),
              SizedBox(height: 20),
              Text('Version 1.0.0'),
            ],
          ),
        ),
      ),
    );
  }
}

class IconBar extends StatelessWidget {
  final String? date;
  final IconData? ico;
  const IconBar(this.date, {super.key, this.ico});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 25.0,
        right: 25.0,
        bottom: 20.0,
        top: 15.0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(ico, size: 28),
          SizedBox(width: 35),

          Text(
            '$date',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            textAlign: TextAlign.start,
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios_sharp, size: 20),
        ],
      ),
    );
  }
}
