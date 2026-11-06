import 'package:flutter/material.dart';

import 'second_page.dart';

class SentBack extends StatefulWidget {
  @override
  _SentBackSt createState() => _SentBackSt();
}

class _SentBackSt extends State<SentBack> {
  String text = 'Some Text';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(32),
              child: Text(text, style: TextStyle(fontSize: 24)),
            ),
            ElevatedButton(
              onPressed: () {
                _returnData(context);
              },
              child: Text("Go To Second Page"),
            ),
          ],
        ),
      ),
    );
  }

  void _returnData(BuildContext context) async {
    Route route = MaterialPageRoute(builder: (context) => SecondPage());
    final result = await Navigator.push(context, route);
    setState(() {
      text = result;
    });
  }
}
