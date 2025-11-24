
import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/core/colores_app.dart';
import 'package:flutter_project_aplication/core/estilos_texto.dart';

class Altura extends StatefulWidget {
 
  final double alturaSeleccionada;
  final Function(double) enCambioAltura;
  const Altura({super.key, required this.alturaSeleccionada, required this.enCambioAltura});
  @override
  State<Altura> createState() => _AlturaState();
}

class _AlturaState extends State<Altura> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: ColoresApp.backgroundComponente,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Text("ALTURA", style: EstilosTexto.textoBody,),
            Text("${widget.alturaSeleccionada.toStringAsFixed(0)} cm", 
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold
              ),
            ),
            Slider(value: widget.alturaSeleccionada, onChanged: (nuevaAltura){
              widget.enCambioAltura(nuevaAltura);
            },
              min: 90,
              max: 220,
              divisions: 100,
              label: widget.alturaSeleccionada.toStringAsFixed(0),
              activeColor: Colors.purpleAccent,
            ),
          ],
        ),
      ),
    );
  }
}