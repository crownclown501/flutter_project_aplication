import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/core/colores_app.dart';
// import 'package:flutter_project_aplication/core/colores_app.dart';  // Assuming this is the correct import path; if not, adjust accordingly.

class Genero extends StatefulWidget {
  final String? generoSeleccionado; //added by me
  final Function(String) medianteGeneroSeleccionado; //added by me
  const Genero({super.key, required this.generoSeleccionado, required this.medianteGeneroSeleccionado});//added by me

  @override
  // TODO: implement build
  State<Genero> createState() => _GeneroState();
}

class _GeneroState extends State<Genero> {
  // ignore: non_constant_identifier_names
  // String? GeneroSeleccionado;
  @override
  
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                // GeneroSeleccionado = "Hombre";
                widget.medianteGeneroSeleccionado("Hombre"); // to validate the genre
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: 12,
                top: 10,
                bottom: 10,
                right: 7,
              ),

              child: Container(
                decoration: BoxDecoration(
                  color:  widget.generoSeleccionado == "Hombre"
                      ? ColoresApp.backgroundComponenteSeleccionado
                      : ColoresApp.backgroundComponente,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/image/Hombre.png",
                        height: 100,
                        color: Colors.cyanAccent,
                      ),
                      Text(
                        "Hombre",
                        style: TextStyle(color: Colors.amber, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                widget.medianteGeneroSeleccionado("Mujer");//added by me
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: 12,
                top: 10,
                bottom: 10,
                right: 10,
              ),

              child: Container(
                decoration: BoxDecoration(
                  color: widget.generoSeleccionado == "Mujer" //added by me
                      ? ColoresApp.backgroundComponenteSeleccionado
                      : ColoresApp.backgroundComponente,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/image/Mujer.png",
                        height: 100,
                        color: Colors.cyanAccent,
                      ),
                      Text(
                        "Mujer",
                        style: TextStyle(color: Colors.amber, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
