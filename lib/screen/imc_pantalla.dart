import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/core/colores_app.dart';
import 'package:flutter_project_aplication/core/estilos_texto.dart';
import 'package:flutter_project_aplication/screen/imc_home.dart';

class ImcResultadoData{
  final Color color;
  final String textoEvaluacion;
  final String textoDescripcion;

  ImcResultadoData({
    required this.color,
    required this.textoEvaluacion,
    required this.textoDescripcion,
  });
}

class ImcPantalla extends StatelessWidget {
  final double altura;
  final int peso;
  const ImcPantalla({super.key,required this.peso,required this.altura});

  @override
  Widget build(BuildContext context) {
    // ignore: non_constant_identifier_names
    double AlturaM = altura/100;
      double resultadoIMC= peso/(AlturaM*AlturaM);
      return Scaffold(
      
      backgroundColor: ColoresApp.background,
      appBar: barraResultado(),
      body:bodyResultado(resultadoIMC, context)
    );
  }

  Padding bodyResultado(double resultado, BuildContext context) {
    final imcData = obtenerColorporIMC(resultado);
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Tu resultado:",  
            style: TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.bold
            )
          ),
          Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top:30, left:15,right: 15,bottom: 30),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: ColoresApp.backgroundComponente,
                borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(imcData.textoEvaluacion, style: TextStyle(
                    fontSize: 30, color: imcData.color,fontWeight: FontWeight.w700
                  )),
                  Text(resultado.toStringAsFixed(2), style: TextStyle(
                    fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold
                  )),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(imcData.textoDescripcion, style: TextStyle(
                      fontSize: 30,color: Colors.white,fontWeight: FontWeight.w400
                    ),
                    textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ),
          ),
         SizedBox(
          
          height: 60,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context, //genera el contexto de navegacion
              MaterialPageRoute(
                builder: (context) =>
                   ImcHome()
                )
              ); 
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.purple),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            child: Text('Calcular IMC', style: EstilosTexto.textoBody),
          ),
        )
        ],
      ),
    );
  }

  AppBar barraResultado() {
    return AppBar(
      title: Text("Resultado"),
      foregroundColor: Colors.white,
      backgroundColor: Colors.purple,
    );
  }

  ImcResultadoData obtenerColorporIMC(double resultado){
    return switch(resultado){
      < 18.5 => ImcResultadoData(
        color: Colors.blue,
        textoEvaluacion: "Peso Bajo", 
        textoDescripcion: "Tu indice de Masa Corporal (IMC) sugiere que estas bajo de peso"
        ),
      < 24.9 => ImcResultadoData(
        color: Colors.green,
        textoEvaluacion: "Peso Normal", 
        textoDescripcion: "Felicidades tu indice de Masa Corporal (IMC) se encuentra en el rango de peso saludable"
        ),
      < 29.99 => ImcResultadoData(
        color: Colors.orange,
        textoEvaluacion: "Sobrepeso", 
        textoDescripcion: "Tu (IMC) sugiere que estas arriba de tu peso recomendado",
        ),
      
      _ => ImcResultadoData(
        color: Colors.red,
        textoEvaluacion: "Obesidad", 
        textoDescripcion: "Tu (IMC) esta elevado sugerimos ir con un especialista",
        ),
     
    };
  }
}