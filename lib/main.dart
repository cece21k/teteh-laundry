import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDKWYXja3qJK1i15lVmo6rEJmE9ccUhDMg",
      appId: "1:566374390972:web:546af510fec44bb7e4c4b9",
      messagingSenderId: "566374390972",
      projectId: "teteh-laundry",
      storageBucket: "teteh-laundry.firebasestorage.app",
    ),
  );
  runApp(const TetehLaundryApp());
}

class TetehLaundryApp extends StatelessWidget {
  const TetehLaundryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teteh Laundry',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

// Fungsi Loading Global
void globalLoading(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(
      child: CircularProgressIndicator(color: Colors.lightBlue),
    ),
  );
}