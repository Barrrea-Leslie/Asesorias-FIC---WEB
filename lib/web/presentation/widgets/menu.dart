import 'package:flutter/material.dart';


class Menu extends StatefulWidget {

  //recibir en parametro la ruta de la opcion

  final String rutaActual;

  const Menu({super.key, required this.rutaActual});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {

  //Variable para saber que opcion esta seleccionada
  int indexSeleccionado = 0;

  final List<String> drawerItems = const [
    'Asesorias en Curso',
    'Solicitudes Pendientes',
    'Reportes',
    'Asesores Diciplinares',
    'Asesores Par',
    'Estudiantes',
    'Cerrar Sesion'
  ];

  final List<String> rutas = const [
    '/asesoriasEnCurso',
    '/solicitudesPendidentes',
    '/reportes',
    '/asesoresDiciplinares',
    '/asesoresPar',
    '/estudiantes',
    '/login'
  ];

  final Color colorPrincipal = const Color(0xFF08338f);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: colorPrincipal,

      child: ListView(

        children: [

          Padding(
            padding: const EdgeInsets.only(top: 20, right: 40, left: 40),
            child: DrawerHeader(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Image.asset('assets/images/fic_logo.png',),
              ),),
            
          ),

          SizedBox(height: 30,),

          ...drawerItems.asMap().entries.map((entry) {
          int index = entry.key;
          String title = entry.value;
          String ruta = rutas[index];

          List<Widget> itemWidgets = [];

          if(index == drawerItems.length - 1){
            itemWidgets.add(const SizedBox(height: 50,));
          }

          itemWidgets.add(_drawerItem(title, index, ruta));
          
          return Column(children: itemWidgets);
        })

        ],

      ),
      
      /* child: ListView.builder(
        
        itemCount: drawerItems.length,
        itemBuilder: (context, index) {
          return _drawerItem(drawerItems[index], index, rutas[index]);
        },
        
      ), */


    );
  }

  //funcion donde se gurda los items de las opciones
  Widget _drawerItem(String title, int index, String ruta){

  
  //comparar si al ruta del menu e sigual a la seleccionada en el menu
  final bool isSeleccionado = ruta == widget.rutaActual;

  //colores si e sselecionada la opcion omsi no lo es
  final Color itemBackgroundColor = isSeleccionado ? Colors.white : colorPrincipal;
  final Color itemTextColor = isSeleccionado ? Colors.black : Colors.white;

  //saber si se le agrega el color blanco a la opcion cuando e seleccionada
  final BoxDecoration? decoracion = isSeleccionado ? BoxDecoration(

    color: itemBackgroundColor,
    borderRadius: const BorderRadius.horizontal(
      right: Radius.circular(30.0),
    ),

  ) : null;

  //para agregarle un icono si la opcion creada fue cerrar sesion

  final bool logOutSeleccionado = index == 6;

  final Icon? icon = logOutSeleccionado ? Icon(Icons.logout, color: Colors.white,): null;

  

  return Padding(
    padding: EdgeInsets.only(right: 40),
    child: Container(
      decoration: decoracion, //Esto see aplica si esta seleccionado
      child: ListTile(
        
        leading: icon,
        title: Text(
          title,
          style: TextStyle(
            color: itemTextColor,
          ),
          ),
          onTap: () {
            if (isSeleccionado) {
              Navigator.pop(context); //esto es por si le das a la opcion en la que ya te encuentras, solo se cierra el menu
            } else{
              Navigator.of(context).pushReplacementNamed(ruta); //con esto se navega a otra pagina emplazando la que estaba
            }
          },
      ),


    ),
    
    );
    
  
}


}

