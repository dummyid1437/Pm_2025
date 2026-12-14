
import 'package:flutter/material.dart';

void main() {
  runApp(const LoveApp());
}

class LoveApp extends StatelessWidget {
  const LoveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shoe Suggestion Under 2000',
      theme: ThemeData(fontFamily: 'Georgia'),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFE0E8),
              Color(0xFFFFA6BD),
              Color(0xFFFF6B91),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.favorite,
                  size: 100,
                  color: Colors.white,
                ),
                const SizedBox(height: 25),
                const Text(
                  'A Little Surprise For You',
                  style: TextStyle(
                    fontSize: 27,
                    color: Color(0xFF9D174D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      pressed = true;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.3),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.favorite,
                          color: Colors.pink,
                          size: 45,
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Ready to search shoes for 2000',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF9D174D),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Tap here ❤️',
                          style: TextStyle(color: Colors.pink),
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 700),
                  child: pressed
                      ? const Text(
                          'I love u Subiksha ❤️',
                          key: ValueKey('love'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )
                      : const SizedBox(
                          key: ValueKey('empty'),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
