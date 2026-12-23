import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(ApiPage());
}

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  Future<void> getUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    print(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: getUsers,
            child: const Text('Get Users'),
          ),
        ),
      ),
    );
  }
}
