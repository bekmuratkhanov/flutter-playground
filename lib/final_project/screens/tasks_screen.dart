import 'package:flutter/material.dart';

class TaskDetailsPage extends StatefulWidget {
  const TaskDetailsPage({super.key});

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  bool _taskDone = true;

  final List<String> _descriptions = [
    'Полный клининг (полы, поверхности)',
    'Разморозить холодильник',
    'Помыть раковину',
  ];

  final List<Map<String, dynamic>> _subtasks = [
    {
      'title': 'Почистить плиту',
      'user': 'София',
      'priority': 'Высокий',
      'done': false,
    },
    {
      'title': 'Выкинуть мусор',
      'user': 'Сами',
      'priority': 'Средний',
      'done': true,
    },
  ];

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(text, style: TextStyle(fontSize: 11, color: color)),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(Icons.arrow_back_ios, size: 18),
          Expanded(
            child: Text(
              'Детали задачи',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          CircleAvatar(
            radius: 12,
            backgroundColor: Colors.teal,
            child: Text(
              'А',
              style: TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
          SizedBox(width: 4),
          CircleAvatar(
            radius: 12,
            backgroundColor: Colors.pink,
            child: Text(
              'С',
              style: TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
          SizedBox(width: 4),
          CircleAvatar(
            radius: 12,
            backgroundColor: Colors.orange,
            child: Text(
              'К',
              style: TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Убрать кухню',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 8),
                _buildTag('Уборка', Colors.blue),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: _taskDone,
                  onChanged: (value) {
                    setState(() {
                      _taskDone = value!;
                    });
                  },
                ),
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.teal,
                  child: Text('А', style: TextStyle(color: Colors.white)),
                ),
                SizedBox(width: 8),
                Text('Алекс', style: TextStyle(fontWeight: FontWeight.w600)),
                Spacer(),
                _buildTag('Высокий', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Описания', style: TextStyle(fontWeight: FontWeight.bold)),
            for (final text in _descriptions)
              Row(
                children: [
                  Checkbox(value: false, onChanged: (value) {}),
                  Expanded(child: Text(text, style: TextStyle(fontSize: 13))),
                  Icon(Icons.edit, size: 14, color: Colors.grey),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubtasksSection() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Субзадачи', style: TextStyle(fontWeight: FontWeight.bold)),
            for (int i = 0; i < _subtasks.length; i++)
              Row(
                children: [
                  Checkbox(
                    value: _subtasks[i]['done'],
                    onChanged: (value) {
                      setState(() {
                        _subtasks[i]['done'] = value;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      _subtasks[i]['title'],
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  _buildTag(
                    _subtasks[i]['priority'],
                    _subtasks[i]['priority'] == 'Высокий'
                        ? Colors.red
                        : Colors.orange,
                  ),
                ],
              ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Создано: 08:30', style: TextStyle(fontSize: 12)),
                Text('Выполнено: 12:45', style: TextStyle(fontSize: 12)),
              ],
            ),
            SizedBox(height: 4),
            Text('Дедлайн был: Сегодня 13:00', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildComment(String name, String time, String text, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 6),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$name ($time)',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          Text(text, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildCommentsSection() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Комментарии', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            _buildComment(
              'Али',
              '12:46',
              'Все готово! Холодильник тоже протер.',
              Color(0xFFE3ECFB),
            ),
            _buildComment(
              'Камиль',
              '13:15',
              'Отличная работа! ✅',
              Color(0xFFE6E8EC),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '12:45, 12 июля\n(на 15 мин, раньше)',
              style: TextStyle(fontSize: 11),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: Text('Изменить'),
          ),
          SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: Text('Повторить (каждую неделю)'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAppBar(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 12),
            children: [
              _buildTitleCard(),
              _buildDescriptionSection(),
              _buildSubtasksSection(),
              _buildCommentsSection(),
            ],
          ),
        ),
        _buildBottomBar(),
      ],
    );
  }
}
