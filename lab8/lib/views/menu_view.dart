import 'package:flutter/material.dart';
import '../main.dart';
import 'register_product_view.dart';
import 'product_list_view.dart';
import 'profile_view.dart';
import 'login_view.dart';

// Opciones del menú con ícono, título y subtítulo
class _MenuOption {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget destination;
  final bool isLogout;

  const _MenuOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.destination,
    this.isLogout = false,
  });
}

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      _MenuOption(
        icon: Icons.add_box_outlined,
        title: 'Registrar Producto',
        subtitle: 'Agregar un nuevo producto al catálogo',
        destination: const RegisterProductView(),
      ),
      _MenuOption(
        icon: Icons.list_alt_rounded,
        title: 'Listado de Productos',
        subtitle: 'Ver todos los productos registrados',
        destination: const ProductListView(),
      ),
      _MenuOption(
        icon: Icons.person_outline,
        title: 'Perfil',
        subtitle: 'Información del usuario',
        destination: const ProfileView(),
      ),
      _MenuOption(
        icon: Icons.logout,
        title: 'Logout',
        subtitle: 'Cerrar sesión',
        destination: const LoginView(),
        isLogout: true,
      ),
    ];

    return Scaffold(
      backgroundColor: primaryBg,
      appBar: AppBar(
        title: const Text('Menú Principal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Bienvenido',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: goldAccent,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Seleccione una opción',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: grayBlue,
                  ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                itemCount: options.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return _MenuCard(option: option);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final _MenuOption option;

  const _MenuCard({required this.option});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: secondaryBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          if (option.isLogout) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => option.destination),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => option.destination),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(option.icon, color: goldAccent, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.title,
                      style: const TextStyle(
                        color: beigeLight,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      option.subtitle,
                      style: const TextStyle(
                        color: grayBlue,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: goldAccent),
            ],
          ),
        ),
      ),
    );
  }
}
