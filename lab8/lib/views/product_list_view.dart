import 'package:flutter/material.dart';
import '../main.dart';

// Datos hardcodeados de ejemplo (sin base de datos ni CRUD)
class _ProductItem {
  final IconData icon;
  final String name;
  final String subtitle;

  const _ProductItem({
    required this.icon,
    required this.name,
    required this.subtitle,
  });
}

const List<_ProductItem> _products = [
  _ProductItem(
    icon: Icons.laptop,
    name: 'Laptop',
    subtitle: 'Laptop de última generación 16GB RAM',
  ),
  _ProductItem(
    icon: Icons.computer,
    name: 'Mouse',
    subtitle: 'Mouse inalámbrico ergonómico',
  ),
  _ProductItem(
    icon: Icons.keyboard,
    name: 'Teclado',
    subtitle: 'Teclado mecánico retroiluminado',
  ),
  _ProductItem(
    icon: Icons.monitor,
    name: 'Monitor',
    subtitle: 'Monitor 4K de 27 pulgadas',
  ),
  _ProductItem(
    icon: Icons.headphones,
    name: 'Audífonos',
    subtitle: 'Audífonos con cancelación de ruido',
  ),
];

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBg,
      appBar: AppBar(
        title: const Text('Listado de Productos'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
            child: Text(
              'Productos Disponibles',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: goldAccent,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              '${_products.length} productos en existencia',
              style: const TextStyle(color: grayBlue, fontSize: 14),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return Card(
                  color: secondaryBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: primaryBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(product.icon, color: goldAccent, size: 28),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        color: beigeLight,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        product.subtitle,
                        style: const TextStyle(color: grayBlue, fontSize: 13),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: goldAccent,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
