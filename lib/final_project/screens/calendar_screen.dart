import 'package:flutter/material.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  int _selectedDay = 12;

  // Дни, где есть события (точки под числом)
  final List<int> _eventDays = [2, 6, 12, 15, 17, 25, 29];

  final List<String> _weekDays = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: const [
          Icon(Icons.arrow_back_ios, size: 18),
          Expanded(
            child: Text(
              'Календарь',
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
        ],
      ),
    );
  }

  Widget _buildDayCell(int day) {
    // Числа вне июля (серые): 29, 30 предыдущего месяца
    final bool otherMonth = day < 1;
    final int shownDay = otherMonth ? 30 + day : day;
    final bool selected = !otherMonth && day == _selectedDay;
    final bool hasEvent = !otherMonth && _eventDays.contains(day);

    return GestureDetector(
      onTap: () {
        if (!otherMonth) {
          setState(() {
            _selectedDay = day;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: selected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$shownDay',
              style: TextStyle(
                fontSize: 15,
                color: selected
                    ? Colors.white
                    : (otherMonth ? Colors.grey : Colors.black),
              ),
            ),
            if (hasEvent)
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: selected ? Colors.white : Colors.teal,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthCard() {
    // Июль 2026: 1 июля — среда, значит перед ним 2 пустые клетки
    final List<Widget> cells = [];
    for (int i = -1; i <= 31; i++) {
      cells.add(_buildDayCell(i));
    }

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            const Text(
              'Июль 2026',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (final d in _weekDays)
                  Expanded(
                    child: Center(
                      child: Text(
                        d,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: cells,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(String date, List<String> events, Color color) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          for (final e in events)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(e, style: const TextStyle(fontSize: 11)),
            ),
        ],
      ),
    );
  }

  Widget _buildEventsGrid() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildEventCard('СЕГОДНЯ, 12 ИЮЛЯ', [
                'Покупки на ужин',
                'День рождения: София',
              ], const Color(0xFFE3ECFB)),
            ),
            Expanded(
              child: _buildEventCard('ЗАВТРА, 13 ИЮЛЯ', [
                'Той у Абишевых',
                'Мировой праздник: Всемирный день Столицы',
              ], const Color(0xFFDDF3E4)),
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildEventCard('ПЯТНИЦА, 17 ИЮЛЯ', [
                'Той у Абишевых',
                'Мировой праздник: Всемирный день эмодзи',
              ], const Color(0xFFFFEFD2)),
            ),
            Expanded(
              child: _buildEventCard('СУББОТА, 25 ИЮЛЯ', [
                'Сбор семьи: за городом',
                'Годовщина свадьбы: Алекс и Мария (10 лет)',
              ], const Color(0xFFFBE0EA)),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [_buildMonthCard(), _buildEventsGrid()],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
