import 'package:asesorias_fic/web/presentation/screens/administrador/asesores_diciplinares/asesores_diciplinares_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/administrador/asesores_par/asesores_par_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/administrador/asesoriasEnCurso/asesorias_en_curso_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/administrador/estudiantes/estudiantes_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/administrador/reportes/reportes_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/administrador/solicitudes_pendientes/solicitudes_penientes_screen.dart';
import 'package:asesorias_fic/web/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';


class AppRoutes {

  static const initialRoute = '/login';

  static Map <String, WidgetBuilder> routes = {

    '/login': (context) => const LoginScreen(),

    '/asesoriasEnCurso': (context) => const AsesoriasEnCursoScreen(),
    '/solicitudesPendidentes': (context) => const SolicitudesPendientesScreen(),
    '/reportes': (context) => const ReportesScreen(),
    '/asesoresDiciplinares': (context) => const AsesoresDiciplinaresScreen(),
    '/asesoresPar': (context) => const AsesoresParScreen(),
    '/estudiantes': (context) => const EstudiantesScreen(),

  };

}


