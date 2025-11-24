import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/core/colores_app.dart';
// import 'package:flutter_project_aplication/core/colores_app.dart';
import 'package:flutter_project_aplication/core/estilos_texto.dart';
// import 'package:flutter_project_aplication/core/estilos_texto.dart';

class Peso extends StatefulWidget {
  final String titulo;

  final int value;
  final Function() enIncremento;
  final Function() enDecremento;
  const Peso({super.key, required this.titulo, required this.value ,required this.enIncremento, required this.enDecremento});

  @override
  State<Peso> createState() => _PesoState();
}

class _PesoState extends State<Peso> {
  int peso = 8;
  // String? GeneroSeleccionado;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColoresApp.backgroundComponente,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          
          children: [
            
            Text(widget.titulo, style: EstilosTexto.textoBody,),
            Text(widget.value.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold
              )
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: null,
                onPressed: () {
                widget.enDecremento();
              },
               shape: CircleBorder(),
               backgroundColor: Colors.purple,
               child: Icon(Icons.remove,color: ColoresApp.acentuado,),
              ),SizedBox(width: 15,),
              FloatingActionButton(
                heroTag: null,
                onPressed: () {
                  widget.enIncremento();  // Llama al método aquí
                },
                shape: CircleBorder(),
                backgroundColor: Colors.purple,
                child: Icon(Icons.add, color: ColoresApp.acentuado),
              )
            ],)
          ],
        ),
      ),
    );

  }
}


    // return Row(

    //   children: [
    //     Expanded(
    //         child: Padding(
    //           padding: const EdgeInsets.only(
    //             left: 12,
    //             top: 10,
    //             bottom: 10,
    //             right: 7,
    //           ),

    //           child: Container(
    //             decoration: BoxDecoration(
    //               color: ColoresApp.backgroundComponente,
    //               borderRadius: BorderRadius.circular(20),
    //             ),
    //             child: Padding(
    //               padding: const EdgeInsets.all(10),
    //               child: Column(
    //                 children: [
    //                   Text(
    //                     "Peso",
    //                     style: TextStyle(color: Colors.white, fontSize: 20),
    //                   ),
    //                   Text("${peso.toStringAsFixed(0)} kg",
    //                     style: TextStyle(
    //                       color: Colors.white,
    //                       fontSize: 16,
    //                       fontWeight: FontWeight.bold
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ),
    //         ),
          
    //     ),
    //     Expanded(
    //       child: Padding(
    //         padding: const EdgeInsets.only(
    //           left: 12,
    //           top: 10,
    //           bottom: 10,
    //           right: 10,
    //         ),

    //         child: Container(
    //           decoration: BoxDecoration(
    //             color: ColoresApp.backgroundComponente,
    //             borderRadius: BorderRadius.circular(20),
    //           ),
    //           child: Padding(
    //             padding: const EdgeInsets.all(10),
    //             child: Column(
    //               children: 
    //               [
    //                 Text(
    //                   "Peso",
    //                   style: TextStyle(color: Colors.white, fontSize: 20),
    //                 ),
    //                 Text("${peso.toStringAsFixed(0)} kg",
    //                   style: TextStyle(
    //                     color: Colors.white,
    //                     fontSize: 16,
    //                     fontWeight: FontWeight.bold
    //                   ),
    //                 ),
                       
    //                 Padding(
    //                   padding: const EdgeInsets.all(13.0),
    //                   child: Row(
    //                     children: [
    //                       ElevatedButton(
    //                         onPressed: () {},
    //                         style: ElevatedButton.styleFrom(
    //                           shape: CircleBorder(
    //                           ),
    //                           padding: const EdgeInsets.all(
    //                             12,
    //                           ), // Adjust this value to change button size (larger padding = bigger button).
    //                           backgroundColor: ColoresApp.backgroundComponenteSeleccionado,
    //                           foregroundColor: ColoresApp.acentuado,
    //                         ),
    //                         child: const Icon(Icons.add, size: 22),
    //                       ),
                          
    //                       ElevatedButton(
    //                         onPressed: () {},
    //                         style: ElevatedButton.styleFrom(
    //                           shape: CircleBorder(
    //                           ),
    //                           padding: const EdgeInsets.all(
    //                             12,
    //                           ), // Same as above; adjust for size.
    //                           backgroundColor: ColoresApp.backgroundComponenteSeleccionado,
    //                           foregroundColor: ColoresApp.acentuado,
    //                         ),
    //                         child: const Icon(Icons.remove, size: 22),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ],
                    
                  
    //             ),
    //           ),
    //         ),
    //       ),
    //     ),
    //   ],
    // );
