import 'package:day4/result_page.dart';
import 'package:flutter/material.dart';

class BMICalc extends StatefulWidget {
  const BMICalc({super.key});

  @override
  State<BMICalc> createState() => _BMICalcState();
}

class _BMICalcState extends State<BMICalc> {
  int height = 170;
  int weight = 60;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(28, 33, 53, 1),
      appBar: AppBar(
        title: Text(
          'DMI CALCULATOR',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color.fromRGBO(36, 38, 59, 1),
      ),
      body: ListView(
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(51, 50, 68, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: 155,
                    height: 180,
                    margin: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.male,
                            size: 120,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Male',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(51, 50, 68, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: 155,
                    height: 180,
                    margin: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.female,
                            size: 120,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Female',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color.fromRGBO(51, 50, 68, 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 330,
                height: 180,
                margin: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'HEIGHT',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          height.toString(),
                          style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'cm',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ],
                    ),
                    Slider(
                      value: height.toDouble(),
                      min: 120.0,
                      max: 220.0,
                      onChanged: (double newValue) {
                        setState(() {
                          height = newValue.round();
                        });
                      },
                      activeColor: Colors.pink,
                      inactiveColor: Colors.white,
                    ),
                  ],
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(51, 50, 68, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: 155,
                    height: 180,
                    margin: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Weight',
                          style: TextStyle(fontSize: 20, color: Colors.grey),
                        ),
                        Text(
                          weight.toString(),
                          style: TextStyle(fontSize: 50, color: Colors.white),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                setState(() {
                                  if (weight > 10) weight--;
                                });
                              },
                              backgroundColor: Color.fromRGBO(36, 38, 59, 1),
                              mini: true,
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                            // SizedBox(width: 20),
                            FloatingActionButton(
                              onPressed: () {
                                setState(() {
                                  if (weight < 120) weight++;
                                });
                              },
                              backgroundColor: Color.fromRGBO(36, 38, 59, 1),
                              mini: true,
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(51, 50, 68, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: 155,
                    height: 180,
                    margin: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Age',
                          style: TextStyle(fontSize: 20, color: Colors.grey),
                        ),
                        Text(
                          age.toString(),
                          style: TextStyle(fontSize: 50, color: Colors.white),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                setState(() {
                                  if (age > 1) age--;
                                });
                              },
                              backgroundColor: Color.fromRGBO(36, 38, 59, 1),
                              mini: true,
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                            // SizedBox(width: 20),
                            FloatingActionButton(
                              onPressed: () {
                                setState(() {
                                  if (age < 80) age++;
                                });
                              },
                              backgroundColor: Color.fromRGBO(36, 38, 59, 1),
                              mini: true,
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ResultPage()),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              height: 60,
              width: double.infinity,
              color: const Color(0xFFEB1555),
              child: const Center(
                child: Text(
                  'CALCULATE BMI',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
