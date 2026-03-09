import 'package:flutter/material.dart';

/// Pantalla Acerca de la Calculadora
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Acerca de',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icono de calculadora
              Icon(
                Icons.calculate,
                size: 80,
                color: Color(0xFF1E88E5),
              ),
              SizedBox(height: 24),
              
              // Nombre de la app
              Text(
                'Calculadora',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              
              // Versión
              Text(
                'Versión 1.0.0',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 32),
              
              // Descripción
              Text(
                'Calculadora científica con funciones avanzadas, '
                'historial y memoria.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 48),
              
              // Información del desarrollador
              Text(
                'Desarrollado por',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Eber Eliecer Fernandez Hernandez',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Desarrollador Flutter',
                style: TextStyle(
                  color: Color(0xFF1E88E5),
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'eberefh@gmail.com',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Camagüey, Cuba',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 24),
              
              // Bio breve
              Text(
                'Desarrollador móvil con experiencia en Flutter, '
                'especializado en arquitecturas limpías (Clean Architecture) '
                'y patrones de gestión de estado como BLoC y GetX.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 13,
                ),
              ),
              SizedBox(height: 48),
              
              // Copyright
              Text(
                '© 2026 Eber Eliecer Fernandez Hernandez',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
