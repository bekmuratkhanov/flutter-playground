import 'package:flutter/material.dart';

void main() {
  runApp(NavTest());
}

class NavTest extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("navTest"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          User user = User(name: 'Bek', age: 34);

          Route route = MaterialPageRoute(
            builder: (context) => ndPage(user: user),
          );

          Navigator.push(context, route);
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
        child: Text("Click"),
      ),
    );
  }
}

class ndPage extends StatelessWidget {
  final User user;

  ndPage({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${user.name} - ${user.age}'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(child: Text("Helloooo)))")),
    );
  }
}

class User {
  final String name;
  final int age;

  User({required this.name, required this.age});
}
