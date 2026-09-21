import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xff0d1726),
        appBar: AppBar(
          backgroundColor: Color(0xff16243a),
          title: Text(
            'TaskFlow',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.settings, color: Colors.white),
            ),
          ],
        ),
        body: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Text(
              'Привет, Бек!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Сегодня у тебя 5 задач',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),
            SizedBox(height: 20),

            task('Изучить StatefulWidget', 'Flutter', true),
            task('Сделать проект на ListView', 'Проект', false),
            task('Прочитать 10 страниц книги', 'Чтение', false),
            task('Потренироваться в Dart', 'Dart', true),
            task('Сделать зарядку', 'Здоровье', false),
            task('Изучить основы HTML/CSS', 'Web', false),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
      ),
    );
  }

  Widget task(String title, String category, bool checked) {
    return Card(
      color: Color(0xff18263a),
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Checkbox(value: checked, onChanged: (value) {}),
        title: Text(title, style: TextStyle(color: Colors.white, fontSize: 17)),
        subtitle: Text(category, style: TextStyle(color: Colors.blue)),
        trailing: Icon(Icons.delete, color: Colors.redAccent),
      ),
    );
  }
}
