import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'Убрать кухню',
      'user': 'Аби',
      'tag': 'Уборка',
      'priority': 'Высокий',
      'time': '10:00',
      'done': false,
    },
    {
      'title': 'Вынести мусор',
      'user': 'Сами',
      'tag': 'Дом',
      'priority': 'Средний',
      'time': '12:00',
      'done': false,
    },
    {
      'title': 'Полить растения',
      'user': 'Камиль',
      'tag': 'Растения',
      'priority': 'Низкий',
      'time': '16:00',
      'done': false,
    },
    {
      'title': 'Оплатить интернет',
      'user': 'Нурда',
      'tag': 'Счета',
      'priority': 'Высокий',
      'time': '18:00',
      'done': false,
    },
  ];

  final List<Map<String, dynamic>> _shopping = [
    {'name': 'Молоко', 'done': true},
    {'name': 'Хлеб', 'done': false},
    {'name': 'Овощи', 'done': false},
    {'name': 'Стиральный порошок', 'done': false},
  ];

  Color _priorityColor(String priority) {
    if (priority == 'Высокий') return Colors.red;
    if (priority == 'Средний') return Colors.orange;
    return Colors.blue;
  }

  Widget _buildAvatar(String letter, Color color) {
    return Padding(
      padding: EdgeInsets.only(right: 8),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: color,
        child: Text(letter, style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Добрый вечер, Журсын',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Row(
                children: [
                  Text(
                    'Наша квартира',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  _buildAvatar('К', Colors.blue),
                  _buildAvatar('А', Colors.teal),
                  _buildAvatar('С', Colors.pink),
                  _buildAvatar('Н', Colors.orange),
                ],
              ),
            ],
          ),
        ),
        Icon(Icons.notifications_none),
      ],
    );
  }

  Widget _buildProgressCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '12 из 18 дел\nвыполнено',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Хорошая работа команды ',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: 0.67,
                          strokeWidth: 8,
                          color: Colors.teal,
                        ),
                      ),
                      Text(
                        '67%',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: 0.67, minHeight: 6),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(int index) {
    final task = _tasks[index];
    return Row(
      children: [
        Checkbox(
          value: task['done'],
          onChanged: (value) {
            setState(() {
              _tasks[index]['done'] = value;
            });
          },
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task['title'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${task['user']}  •  ${task['tag']}',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: _priorityColor(task['priority']).withAlpha(30),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            task['priority'],
            style: TextStyle(
              fontSize: 10,
              color: _priorityColor(task['priority']),
            ),
          ),
        ),
        SizedBox(width: 8),
        Icon(Icons.access_time, size: 14, color: Colors.grey),
        Text(task['time'], style: TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  Widget _buildTodaySection() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Сегодня',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            for (int i = 0; i < _tasks.length; i++) _buildTaskItem(i),
          ],
        ),
      ),
    );
  }

  Widget _buildShoppingCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Список покупок',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 18,
                  color: Colors.teal,
                ),
              ],
            ),
            for (int i = 0; i < _shopping.length; i++)
              Row(
                children: [
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: Checkbox(
                      value: _shopping[i]['done'],
                      onChanged: (value) {
                        setState(() {
                          _shopping[i]['done'] = value;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: Text(
                      _shopping[i]['name'],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            SizedBox(height: 8),
            Text(
              '4 из 8 куплено',
              style: TextStyle(fontSize: 11, color: Colors.teal),
            ),
            LinearProgressIndicator(value: 0.5, minHeight: 4),
          ],
        ),
      ),
    );
  }

  Widget _buildBillsCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Счета', style: TextStyle(fontWeight: FontWeight.bold)),
                Icon(Icons.receipt_long, size: 18, color: Colors.teal),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.wifi, size: 16, color: Colors.blue),
                SizedBox(width: 4),
                Expanded(
                  child: Text('Интернет', style: TextStyle(fontSize: 12)),
                ),
                Text(
                  '8 500 ₸',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.bolt, size: 16, color: Colors.orange),
                SizedBox(width: 4),
                Expanded(
                  child: Text('Электричество', style: TextStyle(fontSize: 12)),
                ),
                Text(
                  '12 300 ₸',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF3F1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Ближайшая оплата\n25 июля',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                  Icon(Icons.calendar_today, size: 16, color: Colors.teal),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _buildHeader(),
        SizedBox(height: 12),
        _buildProgressCard(),
        _buildTodaySection(),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildShoppingCard()),
            Expanded(child: _buildBillsCard()),
          ],
        ),
      ],
    );
  }
}
