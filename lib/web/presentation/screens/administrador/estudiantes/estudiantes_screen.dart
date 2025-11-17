import 'package:asesorias_fic/web/presentation/widgets/menu.dart';
//import 'package:asesorias_fic/web/presentation/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class EstudiantesScreen extends StatelessWidget {
  const EstudiantesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Estudiantes"),
        centerTitle: true,
      ),

      drawer: Menu(rutaActual: '/estudiantes',),

    );
  }
}