import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        FutureProvider<List<User>>(
          create: (_) => UserProvider().loadUserData(),
          initialData: const [],
          catchError: (_, error) => const [],
        ),
        StreamProvider<int>(
          create: (_) => EventProvider().intStream(),
          initialData: 0,
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Provider Demo',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Provider Demo'),
            centerTitle: true,
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.add)),
                Tab(icon: Icon(Icons.person)),
                Tab(icon: Icon(Icons.message)),
              ],
            ),
          ),
          body: const TabBarView(
            children: [MyCountPage(), MyUserPage(), MyEventPage()],
          ),
        ),
      ),
    );
  }
}

class MyCountPage extends StatelessWidget {
  const MyCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CountProvider>();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'ChangeNotifierProvider Example',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 50),
          Text(
            '${count.counterValue}',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: count.decrementCount,
                icon: const Icon(Icons.remove),
                color: Colors.red,
              ),
              IconButton(
                onPressed: count.incrementCount,
                icon: const Icon(Icons.add),
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MyUserPage extends StatelessWidget {
  const MyUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = context.watch<List<User>>();

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(10),
          child: Text('FutureProvider Example', style: TextStyle(fontSize: 17)),
        ),
        Expanded(
          child: users.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];

                    return ListTile(
                      leading: CircleAvatar(child: Text(user.firstName[0])),
                      title: Text('${user.firstName} ${user.lastName}'),
                      subtitle: Text(user.website),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class MyEventPage extends StatelessWidget {
  const MyEventPage({super.key});

  @override
  Widget build(BuildContext context) {
    final event = context.watch<int>();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('StreamProvider Example', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 50),
          Text('$event', style: Theme.of(context).textTheme.headlineLarge),
        ],
      ),
    );
  }
}

class CountProvider extends ChangeNotifier {
  int _count = 0;

  int get counterValue => _count;

  void incrementCount() {
    _count++;
    notifyListeners();
  }

  void decrementCount() {
    if (_count > 0) {
      _count--;
      notifyListeners();
    }
  }
}

class UserProvider {
  final String _dataPath = 'assets/users.json';

  Future<String> loadAsset() async {
    await Future.delayed(const Duration(seconds: 2));
    return rootBundle.loadString(_dataPath);
  }

  Future<List<User>> loadUserData() async {
    final dataString = await loadAsset();

    final Map<String, dynamic> jsonUserData = jsonDecode(dataString);

    return UserList.fromJson(jsonUserData['users']).users;
  }
}

class EventProvider {
  Stream<int> intStream() {
    return Stream<int>.periodic(
      const Duration(seconds: 2),
      (count) => count + 1,
    );
  }
}

class User {
  final String firstName;
  final String lastName;
  final String website;

  const User(this.firstName, this.lastName, this.website);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(json['first_name'], json['last_name'], json['website']);
  }
}

class UserList {
  final List<User> users;

  UserList(this.users);

  factory UserList.fromJson(List<dynamic> usersJson) {
    return UserList(usersJson.map((user) => User.fromJson(user)).toList());
  }
}
