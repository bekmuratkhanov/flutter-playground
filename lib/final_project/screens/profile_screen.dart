import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notifications = true;
  bool _language = true;

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.arrow_back, color: Colors.white, size: 18),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Профиль',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          SizedBox(width: 30),
        ],
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Text(
                'Т',
                style: TextStyle(fontSize: 40, color: Colors.white),
              ),
            ),
            Positioned(
              right: 4,
              bottom: 4,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text(
          'Журсын',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text('Администратор семьи', style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildAccountCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Мой аккаунт', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Почта: tamir.o@mail.com', style: TextStyle(fontSize: 12)),
            SizedBox(height: 4),
            Text('Телефон: +7 701 123 4567', style: TextStyle(fontSize: 12)),
            SizedBox(height: 4),
            Text('Дата рождения: 15 апреля', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildFamilyCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Семейная группа',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text('Алекс (Сын)', style: TextStyle(fontSize: 12)),
            SizedBox(height: 4),
            Text('София (Дочь)', style: TextStyle(fontSize: 12)),
            SizedBox(height: 4),
            Text('Даниър (Муж/Партнёр)', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildBlueButton(String text) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFD6E4FA),
          foregroundColor: Colors.blue,
          padding: EdgeInsets.symmetric(vertical: 4),
        ),
        child: Text(text, style: TextStyle(fontSize: 11)),
      ),
    );
  }

  Widget _buildSettingsCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Настройки', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Icon(Icons.notifications_none, size: 16),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    'Уведомления\n(Пуш, Почта)',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
                Switch(
                  value: _notifications,
                  onChanged: (value) {
                    setState(() {
                      _notifications = value;
                    });
                  },
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.language, size: 16),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    'Язык\n(Русский, English, Kazakh)',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
                Switch(
                  value: _language,
                  onChanged: (value) {
                    setState(() {
                      _language = value;
                    });
                  },
                ),
              ],
            ),
            Row(
              children: const [
                Icon(Icons.palette_outlined, size: 16),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    'Цветовая тема\n(Светлая, Тёмная, Система)',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),
            _buildBlueButton('Управление участниками'),
            _buildBlueButton('Добавить участника'),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionCard() {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Подписка', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Текущий план:', style: TextStyle(fontSize: 11)),
            Text(
              'Семейный Премиум',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text('Окончание: 12 июля 2027', style: TextStyle(fontSize: 11)),
            SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B6FD4),
                  foregroundColor: Colors.white,
                ),
                child: Text('Сменить план', style: TextStyle(fontSize: 11)),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3B6FD4),
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  'Управление оплатой',
                  style: TextStyle(fontSize: 11),
                ),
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
      padding: EdgeInsets.symmetric(horizontal: 12),
      children: [
        _buildAppBar(),
        _buildAvatarSection(),
        SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [_buildAccountCard(), _buildFamilyCard()],
              ),
            ),
            Expanded(
              child: Column(
                children: [_buildSettingsCard(), _buildSubscriptionCard()],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
