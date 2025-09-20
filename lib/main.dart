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

  'paciente': 'Erick Estrella', 

  'sintoma': 'Dolor de cabeza', 

  'fecha': '2025-09-20', 

}); 
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cita guardada ✅')),
      );
    }
  }
  
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Firebase')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _guardarCitaDemo(context),
          child: const Text('Guardar cita demo'),
        ),
      ),
    );
  }
      }