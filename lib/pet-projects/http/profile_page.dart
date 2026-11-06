import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> user;

  const ProfilePage({super.key, required this.user});

  Widget _avatar() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF238636), width: 2),
      ),
      child: CircleAvatar(
        radius: 55,
        backgroundImage: NetworkImage(user['avatar_url']),
      ),
    );
  }

  Widget _userInfo() {
    return Column(
      children: [
        Text(
          user['name'] ?? user['login'] ?? 'Unknown',
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFFE6EDF3),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        Text(
          '@${user['login']}',
          style: const TextStyle(fontSize: 16, color: Color(0xFF8B949E)),
        ),
        if (user['bio'] != null) ...[
          const SizedBox(height: 16),
          Text(
            user['bio'],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFFE6EDF3),
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _statCard(String title, dynamic value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF30363D)),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF8B949E), size: 22),
            const SizedBox(height: 10),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE6EDF3),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(fontSize: 11, color: Color(0xFF8B949E)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statistics() {
    return Row(
      children: [
        _statCard(
          'Repositories',
          user['public_repos'] ?? 0,
          Icons.book_outlined,
        ),
        _statCard('Followers', user['followers'] ?? 0, Icons.people_outline),
        _statCard('Following', user['following'] ?? 0, Icons.person_add_alt_1),
      ],
    );
  }

  Widget _profileDetails() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF30363D)),
      ),
      child: Column(
        children: [
          if (user['location'] != null)
            _detailRow(Icons.location_on_outlined, user['location']),
          if (user['company'] != null)
            _detailRow(Icons.business_outlined, user['company']),
          _detailRow(
            Icons.calendar_today_outlined,
            'Joined ${user['created_at'].toString().substring(0, 10)}',
          ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 19, color: const Color(0xFF8B949E)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFFE6EDF3), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _githubButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.open_in_new),
        label: const Text('View GitHub Profile'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF238636),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Developer Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),
            _avatar(),
            const SizedBox(height: 20),
            _userInfo(),
            const SizedBox(height: 30),
            _statistics(),
            const SizedBox(height: 25),
            _profileDetails(),
            const SizedBox(height: 25),
            _githubButton(),
          ],
        ),
      ),
    );
  }
}
