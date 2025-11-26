import 'package:ex_four/page/secound_screan.dart';
import 'package:flutter/material.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  TextEditingController Controller1 = TextEditingController();
  TextEditingController Controller2 = TextEditingController();
  GlobalKey<FormState> key_of_form = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: key_of_form,
          child: Column(
            children: [
              SizedBox(height: 190),
              Padding(
                padding: const EdgeInsets.only(right: 10, left: 10),
                child: TextFormField(
                  controller: Controller1,
                  decoration: InputDecoration(
                    label: Text("Enter some thing "),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 10, left: 10),
                child: TextFormField(
                  controller: Controller2,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    Controller2.text = Controller1.text;
                  });
                },
                child: Text("print"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                          second_screan(name: Controller2.text),
                    ),
                  );
                },
                child: Text("move to second Screan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
