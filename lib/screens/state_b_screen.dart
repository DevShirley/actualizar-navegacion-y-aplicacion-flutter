import 'package:flutter/material.dart';

class StateBScreen extends StatefulWidget {
  const StateBScreen({super.key});

  @override
  State<StateBScreen> createState() => _StateBScreenState();
}

class _StateBScreenState extends State<StateBScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  bool _hasSaved = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de Usuario'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(
              'assets/images/profile.png',
              height: 140,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 140,
                  color: Colors.orange.shade50,
                  child: const Icon(Icons.person, size: 48, color: Colors.orange),
                );
              },
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.orange.shade50,
              child: _hasSaved
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Nombre: $_name', style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 6),
                        Text('Email: $_email', style: const TextStyle(fontSize: 16)),
                      ],
                    )
                  : const Text('Complete el formulario para guardar perfil'),
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    initialValue: _name,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Ingrese nombre' : null,
                    onSaved: (v) => _name = v?.trim() ?? '',
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _email,
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Ingrese email';
                      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      return emailRegex.hasMatch(v.trim()) ? null : 'Email inválido';
                    },
                    onSaved: (v) => _email = v?.trim() ?? '',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if ((_formKey.currentState?.validate() ?? false)) {
                  _formKey.currentState?.save();
                  setState(() => _hasSaved = true);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Perfil guardado: $_name')));
                }
              },
              child: const Text('Guardar perfil'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}