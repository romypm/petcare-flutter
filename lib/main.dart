import 'package:flutter/material.dart';

void main() {
  runApp(const PetCareApp());
}

/// Aplicación principal de PetCare (MVP).
class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D6B)),
        useMaterial3: true,
      ),
      home: const PetCareHomePlaceholder(),
    );
  }
}

/// Pantalla inicial temporal mientras se implementan las historias del Sprint 1.
class PetCareHomePlaceholder extends StatelessWidget {
  const PetCareHomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PetCare'),
        centerTitle: true,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.pets, size: 64, color: Color(0xFF2E7D6B)),
              SizedBox(height: 16),
              Text(
                'PetCare MVP',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Gestión digital de salud y cuidados de mascotas',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
