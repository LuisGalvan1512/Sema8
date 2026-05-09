import 'package:flutter/material.dart';
import '../main.dart';
import 'menu_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBg,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo / ícono
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: secondaryBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.store_rounded,
                  size: 64,
                  color: goldAccent,
                ),
              ),
              const SizedBox(height: 24),
              // Título
              Text(
                'Login',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: goldAccent,
                      fontSize: 32,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Ingrese sus credenciales',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: grayBlue,
                    ),
              ),
              const SizedBox(height: 40),
              // Campo Email
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined, color: goldAccent),
                ),
                style: const TextStyle(color: beigeLight),
              ),
              const SizedBox(height: 20),
              // Campo Password
              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outlined, color: goldAccent),
                ),
                style: const TextStyle(color: beigeLight),
              ),
              const SizedBox(height: 32),
              // Botón Ingresar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MenuView()),
                    );
                  },
                  child: const Text('Ingresar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
