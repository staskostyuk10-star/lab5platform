import 'package:flutter/material.dart';

bool validateEmail(String email) {
  final RegExp regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
  return regex.hasMatch(email);
}

bool validatePassword(String password) {
  return password.length >= 6;
}

int calculateSquare(int number) {
  return number * number;
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 5',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Colors.tealAccent,
          secondary: Colors.teal,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String email = '';
  String password = '';
  String loginMessage = '';

  void handleLogin() {
    setState(() {
      if (!validateEmail(email)) {
        loginMessage = 'Invalid email';
      } else if (!validatePassword(password)) {
        loginMessage = 'Password too short';
      } else {
        loginMessage = 'Login successful';
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CalculatorScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login - Lab 5')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Login',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('emailField'),
              onChanged: (value) => email = value,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('passwordField'),
              onChanged: (value) => password = value,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: const Key('loginButton'),
              onPressed: handleLogin,
              child: const Text('Login'),
            ),
            const SizedBox(height: 8),
            Text(
              loginMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.tealAccent),
            ),
          ],
        ),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String numberInput = '';
  String squareResult = '';

  void handleSquare() {
    setState(() {
      int? parsedNumber = int.tryParse(numberInput);
      if (parsedNumber != null) {
        squareResult = 'Square: ${calculateSquare(parsedNumber)}';
      } else {
        squareResult = 'Invalid number';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator - Lab 5')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Square Calculator',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => numberInput = value,
              decoration: const InputDecoration(
                labelText: 'Enter a number',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: handleSquare,
              child: const Text('Calculate Square'),
            ),
            const SizedBox(height: 8),
            Text(
              squareResult,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.tealAccent),
            ),
          ],
        ),
      ),
    );
  }
}
