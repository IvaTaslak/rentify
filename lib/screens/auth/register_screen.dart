import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rentify/providers/auth_provider.dart';
import 'package:rentify/utils/app_colors.dart';
import 'package:rentify/utils/validators.dart';
import 'package:rentify/widgets/custom_button.dart';
import 'package:rentify/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  bool _obscurePassword = true;

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    final success = context.read<AuthProvider>().register(
      firstName: _firstName.text,
      lastName: _lastName.text,
      email: _email.text,
      phone: _phone.text,
      password: _password.text,
    );

    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This email is already registered')),
      );
    }
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.home_work_rounded,
                      color: AppColors.primary,
                      size: 60,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Create account',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),

                    const SizedBox(height: 8),

                    const Text('Start your journey with Rentify.'),

                    const SizedBox(height: 24),

                    CustomTextField(
                      label: 'First name',
                      controller: _firstName,
                      icon: Icons.person_outline,
                      validator: Validators.requiredField,
                    ),

                    const SizedBox(height: 14),

                    CustomTextField(
                      label: 'Last name',
                      controller: _lastName,
                      icon: Icons.person_outline,
                      validator: Validators.requiredField,
                    ),

                    const SizedBox(height: 14),

                    CustomTextField(
                      label: 'Email address',
                      controller: _email,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                    ),

                    const SizedBox(height: 14),

                    CustomTextField(
                      label: 'Phone number',
                      controller: _phone,
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: Validators.phone,
                    ),

                    const SizedBox(height: 14),

                    CustomTextField(
                      label: 'Password',
                      controller: _password,
                      icon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      validator: Validators.password,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 14),

                    CustomTextField(
                      label: 'Confirm password',
                      controller: _confirmPassword,
                      icon: Icons.lock_outline,
                      obscureText: _obscurePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Confirm your password';
                        }

                        if (value != _password.text) {
                          return 'Passwords do not match';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    CustomButton(text: 'Create account', onPressed: _register),

                    const SizedBox(height: 12),

                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Already have an account? Sign in'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
