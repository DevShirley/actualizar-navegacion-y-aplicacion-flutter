import 'package:flutter/material.dart';

class StateCScreen extends StatefulWidget {
  const StateCScreen({super.key});

  @override
  State<StateCScreen> createState() => _StateCScreenState();
}

class _StateCScreenState extends State<StateCScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _ctrl = TextEditingController();
  final List<String> _comments = [];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comentarios'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(
              'assets/images/comments.png',
              height: 140,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 140,
                  color: Colors.green.shade50,
                  child: const Icon(Icons.image_not_supported, size: 48, color: Colors.green),
                );
              },
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.green.shade50,
              child: const Text('Agrega comentarios y aparecen en la lista'),
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _ctrl,
                decoration: const InputDecoration(labelText: 'Comentario'),
                maxLines: 4,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Ingrese un comentario' : null,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if ((_formKey.currentState?.validate() ?? false)) {
                  final text = _ctrl.text.trim();
                  setState(() {
                    _comments.add(text);
                    _ctrl.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comentario agregado')));
                }
              },
              child: const Text('Agregar comentario'),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _comments.isEmpty
                  ? const Center(child: Text('Sin comentarios'))
                  : ListView.separated(
                      itemCount: _comments.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(_comments[index]),
                        );
                      },
                    ),
            ),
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