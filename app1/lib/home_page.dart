import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'services/auth_service.dart';
import 'login_page.dart';
import 'dart:math';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Random random = Random();
  List<int> numbers = [];
  int? selectedNumber;

  void generateNumber() {
  int num;

  do {
    num = random.nextInt(100) + 1;
  } while (numbers.contains(num));

  setState(() {
    selectedNumber = num;

    numbers.add(num);
    
    if (numbers.length > 12) {
      numbers.removeAt(0);
    }
  });
}

  @override

  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.account_circle,
              size: 90,
              color: Colors.blue,
            ),

            const SizedBox(height: 15),

            Text(
              "Welcome ${user?.displayName ?? 'User'}",
              style: const TextStyle(fontSize: 25),
            ),

            const SizedBox(height: 25),

            Text(user?.email ?? ""),

            const SizedBox(height: 30),

            Text(
              selectedNumber?.toString() ?? '',
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
  ),
),

            ElevatedButton(
              onPressed: generateNumber,
              child: const Text("Generate Number"),
            ),

            ElevatedButton(
              onPressed: () async {

                await AuthService().logout();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },

              child: const Text("Logout"),
            ),

          ],
        ),
      ),
    );
  }
}
