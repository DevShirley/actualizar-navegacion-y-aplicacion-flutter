import 'package:flutter/material.dart';
// Pantallas existentes y nuevas
import 'screens/counter_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/state_a_screen.dart';
import 'screens/state_b_screen.dart';
import 'screens/state_c_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'POO en Flutter - Demo Educativa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Route _createAnimatedRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final scaleTween = Tween<double>(begin: 0.95, end: 1.0).chain(CurveTween(curve: Curves.easeOut));
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation.drive(scaleTween), child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Programación Orientada a Objetos'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Encabezado: intenta cargar asset 'assets/images/logo.png', si falla muestra Icon de fallback
                Image.asset(
                  'assets/images/logo.png',
                  height: 80,
                  width: 80,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.school, size: 80, color: Colors.indigo);
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ejemplos de POO en Flutter',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Código modularizado en archivos separados',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Botón 1: Navegar a CounterScreen (con animación)
                _buildNavigationCard(
                  context: context,
                  title: 'Ejemplo 1: Contador',
                  description: 'Clase Counter con lógica de negocio',
                  icon: Icons.add_circle_outline,
                  color: Colors.blue,
                  onTap: () {
                    Navigator.of(context).push(_createAnimatedRoute(const CounterScreen()));
                  },
                  concepts: [
                    '✓ Encapsulamiento',
                    '✓ Métodos públicos',
                    '✓ Propiedades privadas',
                  ],
                ),
                const SizedBox(height: 16),

                // Botón 2: Navegar a UserProfileScreen (con animación)
                _buildNavigationCard(
                  context: context,
                  title: 'Ejemplo 2: Perfil de Usuario',
                  description: 'Clase User como modelo de datos',
                  icon: Icons.person_outline,
                  color: Colors.purple,
                  onTap: () {
                    Navigator.of(context).push(_createAnimatedRoute(const UserProfileScreen()));
                  },
                  concepts: [
                    '✓ Constructores múltiples',
                    '✓ Factory constructors',
                    '✓ Métodos de instancia',
                  ],
                ),
                const SizedBox(height: 16),

                // Nuevos botones con títulos descriptivos
                _buildNavigationCard(
                  context: context,
                  title: 'Lista de Tareas',
                  description: 'Agregar, completar y eliminar tareas',
                  icon: Icons.checklist,
                  color: Colors.teal,
                  onTap: () {
                    Navigator.of(context).push(_createAnimatedRoute(const StateAScreen()));
                  },
                  concepts: [
                    '✓ Form y FormField',
                    '✓ ListView y estado dinámico',
                  ],
                ),
                const SizedBox(height: 12),
                _buildNavigationCard(
                  context: context,
                  title: 'Perfil de Usuario',
                  description: 'Formulario y validación de email',
                  icon: Icons.person,
                  color: Colors.orange,
                  onTap: () {
                    Navigator.of(context).push(_createAnimatedRoute(const StateBScreen()));
                  },
                  concepts: [
                    '✓ Validación de email',
                    '✓ Mostrar datos guardados',
                  ],
                ),
                const SizedBox(height: 12),
                _buildNavigationCard(
                  context: context,
                  title: 'Comentarios',
                  description: 'Agregar comentarios multilinea y ver la lista',
                  icon: Icons.comment,
                  color: Colors.green,
                  onTap: () {
                    Navigator.of(context).push(_createAnimatedRoute(const StateCScreen()));
                  },
                  concepts: [
                    '✓ Form multilinea',
                    '✓ ListView con comentarios',
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationCard({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required List<String> concepts,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      // Evita API deprecada withOpacity: construir color con alpha
                      color: Color.fromRGBO(color.red, color.green, color.blue, 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: color),
                ],
              ),
              const SizedBox(height: 16),
              ...concepts.map(
                (concept) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(concept, style: const TextStyle(fontSize: 13)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
