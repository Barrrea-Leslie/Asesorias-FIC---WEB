import 'package:asesorias_fic/web/presentation/widgets/menu.dart';
//import 'package:asesorias_fic/web/presentation/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class AsesoriasEnCursoScreen extends StatelessWidget {
  const AsesoriasEnCursoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Asesorias en curso'),
        centerTitle: true,
      ),

      drawer: Menu(rutaActual: '/asesoriasEnCurso',),

    );
  }
}