import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AppState())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _showLogin = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartHealth Claims',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: Consumer<AppState>(
        builder: (context, appState, _) {
          if (appState.isAuthenticated) {
            return const HomeScreen();
          }
          return _showLogin
              ? LoginScreen(
                  onRegisterTap: () {
                    setState(() {
                      _showLogin = false;
                    });
                  },
                )
              : RegisterScreen(
                  onLoginTap: () {
                    setState(() {
                      _showLogin = true;
                    });
                  },
                );
        },
      ),
    );
  }
}
