import 'package:flutter/material.dart';

class BoletasScreen extends StatefulWidget {
  const BoletasScreen({super.key});

  @override
  State<BoletasScreen> createState() => _BoletasScreenState();
}

class _BoletasScreenState extends State<BoletasScreen> {
  bool _isLoading = false;
  List<Map<String, dynamic>> _boletas = [];

  @override
  void initState() {
    super.initState();
    _loadBoletas();
  }

  Future<void> _loadBoletas() async {
    setState(() => _isLoading = true);

    // TODO: Cargar boletas desde API
    await Future.delayed(const Duration(seconds: 1));

    // Datos de ejemplo (vacío por ahora)
    setState(() {
      _boletas = [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_boletas.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No hay boletas disponibles',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadBoletas,
              icon: const Icon(Icons.refresh),
              label: const Text('Actualizar'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadBoletas,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _boletas.length,
        itemBuilder: (context, index) {
          final boleta = _boletas[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.receipt),
              ),
              title: Text('Boleta #${boleta['numero']}'),
              subtitle: Text(boleta['fecha']),
              trailing: Text(
                '\$${boleta['monto']}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              onTap: () {
                // TODO: Navegar a detalle de boleta
              },
            ),
          );
        },
      ),
    );
  }
}
