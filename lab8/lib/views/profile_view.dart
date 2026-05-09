import 'package:flutter/material.dart';
import '../main.dart';

// Datos estáticos del perfil (solo visuales, sin backend)
const String _name = 'Luis';
const String _lastName = 'Galván';
const String _birthDate = '15 de marzo de 1998';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBg,
      appBar: AppBar(
        title: const Text('Perfil'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Avatar
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: secondaryBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 80,
                  color: goldAccent,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '$_name $_lastName',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: goldAccent,
                    ),
              ),
              const SizedBox(height: 32),
              // Tarjeta de información
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: secondaryBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _ProfileRow(label: 'Nombre', value: _name),
                    const SizedBox(height: 20),
                    _ProfileRow(label: 'Apellido', value: _lastName),
                    const SizedBox(height: 20),
                    _ProfileRow(label: 'Fecha de nacimiento', value: _birthDate),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(
              color: grayBlue,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: beigeLight,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
