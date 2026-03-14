import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:copy8/homescreen.dart';
import 'package:copy8/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favoritesprovider.dart';
import 'firebase_options.dart';
import 'login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(create: (_) =>FavoritesProvider(), child: const MainApp(),));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: authcheckstate(),
      routes: { "signup":(context) => Signup()},
    );
  }
}

class authcheckstate extends StatefulWidget {
  const authcheckstate({super.key});

  @override
  State<authcheckstate> createState() => _authcheckstateState();
}

class _authcheckstateState extends State<authcheckstate> {
  @override
  void initState() {
    super.initState();
    checkAuthState();
  }
  bool isLoading = true;
  bool isLoggedIn = false;
  Future<void> checkAuthState() async {
    await Future.delayed(const Duration(seconds: 1)); // Optional splash delay
    final user = FirebaseAuth.instance.currentUser;
    setState(() {
      isLoggedIn = user != null;
      isLoading = false;
    });
  }

  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    } else {
      return isLoggedIn ? Homescreen() : Login(); //////////to save user status
    }
  }
}

