import 'dart:convert';
import 'package:flutter/material.dart';

class User {
  final int id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name'], email: json['email']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email};
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: JsonPage());
  }
}

class JsonPage extends StatelessWidget {
  JsonPage({super.key});

  final User user = User(id: 1, name: 'Bek', email: 'bek@gmail.com');

  @override
  Widget build(BuildContext context) {
    String jsonString = jsonEncode(user.toJson());

    Map<String, dynamic> decodedJson = jsonDecode(jsonString);

    User decodedUser = User.fromJson(decodedJson);

    return Scaffold(
      appBar: AppBar(title: const Text('JSON Serialization')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Original User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('ID: ${user.id}'),
            Text('Name: ${user.name}'),
            Text('Email: ${user.email}'),
            const SizedBox(height: 25),
            const Text(
              'JSON String',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(jsonString),
            const SizedBox(height: 25),
            const Text(
              'Decoded User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('ID: ${decodedUser.id}'),
            Text('Name: ${decodedUser.name}'),
            Text('Email: ${decodedUser.email}'),
          ],
        ),
      ),
    );
  }
}
