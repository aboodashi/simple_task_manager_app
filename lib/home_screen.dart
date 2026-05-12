import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int count = 0;
  @override
  void initState() {
    super.initState();
    loadCounter();
  }

  // load saved counter value
  void loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    count = prefs.getInt('counter') ?? 0;
  }

  // Increase + save
  void counterIncrease() async {
    final pref = await SharedPreferences.getInstance();
    setState(() {
      count++;
    });
    pref.setInt('counter', count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      floatingActionButton: FloatingActionButton(
        onPressed: counterIncrease,
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("$count", style: TextStyle(fontSize: 40))],
        ),
      ),
    );
  }
}
