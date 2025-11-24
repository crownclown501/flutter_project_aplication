import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/components/altura.dart';
import 'package:flutter_project_aplication/components/genero.dart';
import 'package:flutter_project_aplication/components/peso.dart';
import 'package:flutter_project_aplication/screen/imc_pantalla.dart';

class ImcHome extends StatefulWidget {
  const ImcHome({super.key});

  @override
  State<ImcHome> createState() => _ImcHomeState();
}

class _ImcHomeState extends State<ImcHome> {
  // ignore: non_constant_identifier_names
  int EdadSeleccionada = 20;
  // ignore: non_constant_identifier_names
  int PesoSeleccionado = 60;
  double alturaS = 120;
  String? generoSeleccinado;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Genero(generoSeleccionado: generoSeleccinado, medianteGeneroSeleccionado: (genero){
          setState(() {
            generoSeleccinado = genero;
          });
        },),
        Altura(
          alturaSeleccionada: alturaS,
          enCambioAltura: (nuevaAltura) {
            setState(() {
              alturaS = nuevaAltura;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(
                child: Peso(
                  titulo: "Peso",
                  value: PesoSeleccionado,
                  enDecremento: () {
                    if (PesoSeleccionado > 10) {
                      setState(() {
                        PesoSeleccionado--;
                      });
                    }
                  },
                  enIncremento: () {
                    setState(() {
                      PesoSeleccionado++;
                    });
                  },
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Peso(
                  titulo: "Edad",
                  value: EdadSeleccionada,
                  enDecremento: () {
                    if (EdadSeleccionada > 0) {
                      setState(() {
                        EdadSeleccionada--;
                      });
                    }
                  },
                  enIncremento: () {
                    if (EdadSeleccionada < 120) {
                      setState(() {
                        EdadSeleccionada++;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(top: 5, bottom: 2, left: 8, right: 8),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(context, //genera el contexto de navegacion
                MaterialPageRoute(
                  builder: (context) =>
                    ImcPantalla(peso: PesoSeleccionado,altura: alturaS)
                )
              ); 
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Botón",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
