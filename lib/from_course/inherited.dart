import 'package:flutter/material.dart';

void main() {
  runApp(Inherited());
}

class Inherited extends StatefulWidget {
  const Inherited({super.key});

  @override
  State<Inherited> createState() => _InheritedState();
}

class _InheritedState extends State<Inherited> {
  int _quant = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Family'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(color: Colors.amber),
                height: 100,
                width: 200,
                child: Column(
                  children: [
                    Text('Members'),
                    Text('$_quant'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _quant++;
                            });
                          },
                          icon: Icon(Icons.add),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              _quant = (_quant - 1).clamp(0, 999999);
                            });
                          },
                          icon: Icon(Icons.remove),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              _quant = 0;
                            });
                          },
                          icon: Icon(Icons.refresh),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Text('There are $_quant members of the family'),
            ],
          ),
        ),
      ),
    );
  }
}
