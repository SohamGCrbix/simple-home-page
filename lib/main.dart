import 'package:flutter/material.dart';
import 'package:simple_home_page/pages/home_page.dart';

void main() {
  runApp(const MyFlutterApp());
}

class MyFlutterApp extends StatefulWidget {
  const MyFlutterApp({super.key});

  @override
  State<MyFlutterApp> createState() => _MyFlutterAppState();
}

class _MyFlutterAppState extends State<MyFlutterApp> {
  int counter = 0;

  void changePosition() {
    setState(() {
      if (counter == 2) {
        counter = 0;
      } else {
        counter++;
      }
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("My Flutter Project"),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: counter == 0
                ? MainAxisAlignment.start
                : counter == 1
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: counter == 0
                ? MainAxisAlignment.start
                : counter == 1
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.end,
                children: [
                  ElevatedButton(onPressed: changePosition, child: Text("Press")),
                ],
              ),
              Container(
                height: 200,
                width: 300,
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.pinkAccent,
                ),
              ),
              Image.asset("assets/images/Error.png"),
              Image.asset("assets/images/ICAR.png"),
              Image.asset("assets/images/Error.png"),
          
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.blue,
          child: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.home, color: Colors.white),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context)=>HomePage())),
            ),
          ),
        ),
      ),
    );
  }
}
