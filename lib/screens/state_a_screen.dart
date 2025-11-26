import 'package:flutter/material.dart';

class StateAScreen extends StatefulWidget {
  const StateAScreen({super.key});

  @override
  State<StateAScreen> createState() => _StateAScreenState();
}

class _StateAScreenState extends State<StateAScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _taskCtrl = TextEditingController();
  final List<_TodoItem> _tasks = [];

  @override
  void dispose() {
    _taskCtrl.dispose();
    super.dispose();
  }

  void _addTask() {
    if ((_formKey.currentState?.validate() ?? false)) {
      setState(() {
        _tasks.add(_TodoItem(title: _taskCtrl.text.trim()));
        _taskCtrl.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tarea añadida')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tareas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(
              'assets/images/todo.png',
              height: 140,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 140,
                  color: Colors.teal.shade50,
                  child: const Icon(Icons.checklist, size: 48, color: Colors.teal),
                );
              },
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.teal.shade50,
              child: const Text('Agrega tareas y márcalas como completadas'),
            ),
            const SizedBox(height: 12),

            // Form para añadir tarea
            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _taskCtrl,
                      decoration: const InputDecoration(labelText: 'Nueva tarea'),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Ingrese una tarea' : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _addTask,
                    child: const Text('Añadir'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Lista de tareas
            Expanded(
              child: _tasks.isEmpty
                  ? const Center(child: Text('No hay tareas'))
                  : ListView.separated(
                      itemCount: _tasks.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final t = _tasks[index];
                        return ListTile(
                          leading: Checkbox(
                            value: t.done,
                            onChanged: (v) => setState(() => t.done = v ?? false),
                          ),
                          title: Text(
                            t.title,
                            style: TextStyle(decoration: t.done ? TextDecoration.lineThrough : null),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => setState(() => _tasks.removeAt(index)),
                          ),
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

class _TodoItem {
  String title;
  bool done;
  _TodoItem({required this.title, this.done = false});
}