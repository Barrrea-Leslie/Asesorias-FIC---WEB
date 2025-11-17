import 'package:flutter/material.dart';


class MenuLateral extends StatefulWidget {
  const MenuLateral({super.key});

  @override
  State<MenuLateral> createState() => _MenuLateralState();
}

class _MenuLateralState extends State<MenuLateral> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(

      selectedIndex: selectedIndex,

      onDestinationSelected: (index) {
        setState(() {
          selectedIndex = index;
        });

        switch (index) {
          case 0:
            Navigator.pushNamed(context, '/asesoriasEnCurso');
            break;
          case 1:
            Navigator.pushNamed(context, '/solicitudesPenidentes');
            break;
          case 2:
            Navigator.pushNamed(context, '/reportes');
            break;
          case 3:
            Navigator.pushNamed(context, '/asesoresDiciplinares');
            break;
          case 4:
            Navigator.pushNamed(context, '/asesoresPar');
            break;
          case 5:
            Navigator.pushNamed(context, '/estudiantes');
            break;
          case 6:
            Navigator.pushNamed(context, '/login');
            break;
        }
      },
      

      children: [

        DrawerHeader(

          decoration: BoxDecoration(
            
          ),
          
          
          child: Image.asset('assets/images/fic_logo.png',),

        ),

        SizedBox(height: 30),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Asesorias en curso'),
          
          
        ),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Solicitudes pendientes'),
          
        ),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Reportes'),
        ),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Asesores diciplinares'),
        ),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Asesores par'),
        ),

        NavigationDrawerDestination(
          icon: Container(),
          label: Text('Estudiantes'),
        ),

        SizedBox(height: 50,),

        NavigationDrawerDestination(
          icon: Icon(Icons.logout),
          label: Text('Cerrar Sesion'),
          
          
          ),
      ],
    );
  }
}