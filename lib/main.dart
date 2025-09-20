import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';              
import 'package:cloud_firestore/cloud_firestore.dart';
 
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // usa tu firebase_options.dart
  );
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), // pantalla simple con el botón
    );
  }
}
 
class HomePage extends StatelessWidget {
  const HomePage({super.key});
 
  Future<void> _guardarCitaDemo(BuildContext context) async {
    await FirebaseFirestore.instance.collection('citas_prueba').add({

  'paciente': 'Manuel Fort',

  'sintoma': 'Dolor de panza',

  'fecha': '2025-09-20',

});
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cita guardada ✅')),
      );
    }
  }

  Future<void> _agregar10Pacientes(BuildContext context) async {
    // Lista de 10 pacientes con datos realistas
    final List<Map<String, dynamic>> pacientes = [
      {
        'paciente': 'María González',
        'edad': 35,
        'telefono': '+1234567890',
        'email': 'maria.gonzalez@email.com',
        'sintoma': 'Dolor de cabeza intenso',
        'fecha': '2025-01-15',
        'hora': '10:00',
        'prioridad': 'Media',
        'notas': 'Paciente refiere dolor desde hace 3 días'
      },
      {
        'paciente': 'Carlos Rodríguez',
        'edad': 42,
        'telefono': '+1234567891',
        'email': 'carlos.rodriguez@email.com',
        'sintoma': 'Fiebre alta',
        'fecha': '2025-01-16',
        'hora': '14:30',
        'prioridad': 'Alta',
        'notas': 'Temperatura de 39°C, requiere atención inmediata'
      },
      {
        'paciente': 'Ana López',
        'edad': 28,
        'telefono': '+1234567892',
        'email': 'ana.lopez@email.com',
        'sintoma': 'Tos persistente',
        'fecha': '2025-01-17',
        'hora': '09:15',
        'prioridad': 'Baja',
        'notas': 'Tos seca desde hace una semana'
      },
      {
        'paciente': 'Javier Martínez',
        'edad': 55,
        'telefono': '+1234567893',
        'email': 'javier.martinez@email.com',
        'sintoma': 'Dolor de espalda crónico',
        'fecha': '2025-01-18',
        'hora': '11:45',
        'prioridad': 'Media',
        'notas': 'Dolor lumbar que irradia a pierna derecha'
      },
      {
        'paciente': 'Laura Hernández',
        'edad': 31,
        'telefono': '+1234567894',
        'email': 'laura.hernandez@email.com',
        'sintoma': 'Náuseas y vómitos',
        'fecha': '2025-01-19',
        'hora': '16:20',
        'prioridad': 'Alta',
        'notas': 'Episodios recurrentes, posible deshidratación'
      },
      {
        'paciente': 'Miguel Sánchez',
        'edad': 48,
        'telefono': '+1234567895',
        'email': 'miguel.sanchez@email.com',
        'sintoma': 'Mareos frecuentes',
        'fecha': '2025-01-20',
        'hora': '08:30',
        'prioridad': 'Media',
        'notas': 'Mareos al levantarse, posible hipotensión'
      },
      {
        'paciente': 'Carmen Pérez',
        'edad': 39,
        'telefono': '+1234567896',
        'email': 'carmen.perez@email.com',
        'sintoma': 'Dolor de estómago',
        'fecha': '2025-01-21',
        'hora': '13:00',
        'prioridad': 'Baja',
        'notas': 'Dolor epigástrico después de comidas'
      },
      {
        'paciente': 'David Ruiz',
        'edad': 33,
        'telefono': '+1234567897',
        'email': 'david.ruiz@email.com',
        'sintoma': 'Insomnio crónico',
        'fecha': '2025-01-22',
        'hora': '15:45',
        'prioridad': 'Media',
        'notas': 'Dificultad para conciliar el sueño desde hace meses'
      },
      {
        'paciente': 'Isabel Torres',
        'edad': 26,
        'telefono': '+1234567898',
        'email': 'isabel.torres@email.com',
        'sintoma': 'Dolor de garganta',
        'fecha': '2025-01-23',
        'hora': '10:30',
        'prioridad': 'Baja',
        'notas': 'Irritación en garganta, posible infección viral'
      },
      {
        'paciente': 'Roberto Jiménez',
        'edad': 61,
        'telefono': '+1234567899',
        'email': 'roberto.jimenez@email.com',
        'sintoma': 'Presión arterial alta',
        'fecha': '2025-01-24',
        'hora': '12:15',
        'prioridad': 'Alta',
        'notas': 'Hipertensión no controlada, requiere ajuste de medicación'
      }
    ];

    int contador = 0;
    for (var paciente in pacientes) {
      try {
        await FirebaseFirestore.instance.collection('citas_prueba').add(paciente);
        contador++;
      } catch (e) {
        print('Error al agregar paciente: $e');
      }
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$contador pacientes agregados exitosamente ✅'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }
  
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Firebase - DoctorApp')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Gestión de Pacientes',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => _guardarCitaDemo(context),
              icon: const Icon(Icons.person_add),
              label: const Text('Guardar cita demo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _agregar10Pacientes(context),
              icon: const Icon(Icons.group_add),
              label: const Text('Agregar 10 pacientes'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Los pacientes se guardarán en la colección "citas_prueba"',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
      }