import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rentify/providers/auth_provider.dart';
import 'package:rentify/screens/home/home_screen.dart';

import 'login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.isLoggedIn) {
      return const HomeScreen();
    }

    return const LoginScreen();
  }
}
