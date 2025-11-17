import 'package:asesorias_fic/web/presentation/widgets/menu.dart';
//import 'package:asesorias_fic/web/presentation/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class AsesoresParScreen extends StatelessWidget {
  const AsesoresParScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Asesores Par"),
        centerTitle: true,
      ),

      drawer: Menu(rutaActual: '/asesoresPar',),

    );
  }
}