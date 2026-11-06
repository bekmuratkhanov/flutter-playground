import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  @override
  _SecondPageSt createState() => _SecondPageSt();
}

class _SecondPageSt extends State<SecondPage> {
  TextEditingController textFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(24),
              child: TextField(
                controller: textFieldController,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                String textToSendBack = textFieldController.text;
                Navigator.pop(context, textToSendBack);
              },
              child: Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }
}
