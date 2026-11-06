import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;

  Future<void> searchUser() async {
    final username = searchController.text.trim();

    if (username.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a username';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.github.com/users/$username'),
      );

      if (response.statusCode == 200) {
        final user = jsonDecode(response.body);

        if (!mounted) return;

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage(user: user)),
        );
      } else if (response.statusCode == 404) {
        setState(() {
          errorMessage = 'User not found. Try another username.';
        });
      } else {
        setState(() {
          errorMessage = 'Something went wrong. Try again.';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Connection failed. Check your internet.';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Widget _header() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF161B22),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF30363D)),
          ),
          child: const Icon(Icons.code, size: 55, color: Color(0xFFE6EDF3)),
        ),
        const SizedBox(height: 24),
        const Text(
          'GitHub Explorer',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFFE6EDF3),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Discover developers around the world.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: Color(0xFF8B949E)),
        ),
      ],
    );
  }

  Widget _searchField() {
    return TextField(
      controller: searchController,
      style: const TextStyle(color: Color(0xFFE6EDF3)),
      decoration: InputDecoration(
        hintText: 'Search username...',
        hintStyle: const TextStyle(color: Color(0xFF8B949E)),
        prefixIcon: const Icon(Icons.search, color: Color(0xFF8B949E)),
        filled: true,
        fillColor: const Color(0xFF161B22),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF30363D)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF30363D)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF238636), width: 1.5),
        ),
      ),
      onSubmitted: (_) => searchUser(),
    );
  }

  Widget _searchButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : searchUser,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF238636),
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF30363D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'Search GitHub',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
    );
  }

  Widget _errorWidget() {
    if (errorMessage == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF2D1518),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFDA3633)),
      ),
      child: Text(
        errorMessage!,
        style: const TextStyle(color: Color(0xFFFF7B72), fontSize: 13),
        textAlign: TextAlign.center,
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.code, size: 25),
            const SizedBox(width: 10),
            const Text(
              'GitHub Explorer',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _header(),
              const SizedBox(height: 45),
              _searchField(),
              const SizedBox(height: 14),
              _searchButton(),
              const SizedBox(height: 20),
              if (isLoading)
                const CircularProgressIndicator(color: Color(0xFF238636)),
              _errorWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
