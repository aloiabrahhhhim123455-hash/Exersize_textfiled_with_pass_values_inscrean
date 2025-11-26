import 'package:flutter/material.dart';

class second_screan extends StatefulWidget {
  const second_screan({super.key, required this.name});
  final String name;

  @override
  State<second_screan> createState() => _second_screanState();
}

class _second_screanState extends State<second_screan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 150),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.blueGrey,
                ),
                height: 200,
                width: 300,
        
                child: Center(child: Text(widget.name)),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("move to the first screan"),
            ),
          ],
        ),
      ),
    );
  }
}
