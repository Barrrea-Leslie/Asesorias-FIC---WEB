import 'package:asesorias_fic/web/presentation/widgets/menu.dart';
//import 'package:asesorias_fic/web/presentation/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class SolicitudesPendientesScreen extends StatelessWidget {
  const SolicitudesPendientesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Solicitudes Pendientes"),
        centerTitle: true,
      ),

      drawer: Menu(rutaActual: '/solicitudesPendidentes',),

    );
  }
}