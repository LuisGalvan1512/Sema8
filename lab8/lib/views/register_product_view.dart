import 'package:flutter/material.dart';
import '../main.dart';

class RegisterProductView extends StatelessWidget {
  const RegisterProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBg,
      appBar: AppBar(
        title: const Text('Registrar Producto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Nuevo Producto',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: goldAccent,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Complete los campos del producto',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: grayBlue,
                  ),
            ),
            const SizedBox(height: 32),
            // Nombre del producto
            const _CustomTextField(
              label: 'Nombre del producto',
              icon: Icons.shopping_bag_outlined,
            ),
            const SizedBox(height: 20),
            // Descripción
            const _CustomTextField(
              label: 'Descripción',
              icon: Icons.description_outlined,
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            // Precio
            const _CustomTextField(
              label: 'Precio',
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            // Stock
            const _CustomTextField(
              label: 'Stock',
              icon: Icons.inventory_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            // Categoría
            const _CustomTextField(
              label: 'Categoría',
              icon: Icons.category_outlined,
            ),
            const SizedBox(height: 32),
            // Botón Guardar Producto
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Producto visualizado (sin guardar)'),
                      backgroundColor: secondaryBg,
                    ),
                  );
                },
                child: const Text('Guardar Producto'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final int maxLines;
  final TextInputType keyboardType;

  const _CustomTextField({
    required this.label,
    required this.icon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: goldAccent),
      ),
      style: const TextStyle(color: beigeLight),
    );
  }
}
