import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   int lcounter=1;

    void incCount() {
      setState(() {
        lcounter++;
      });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen"), backgroundColor: Colors.blue),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: lcounter,
            itemBuilder: (context, index) {
              return Container(
                color: Colors.greenAccent,
                child: ListTile(
                  leading: IconButton(onPressed: incCount, icon: Icon(Icons.add)),
                  title: TextField(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
