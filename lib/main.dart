// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_project_aplication/components/altura.dart';
import 'package:flutter_project_aplication/core/colores_app.dart';
import 'package:flutter_project_aplication/components/genero.dart';
import 'package:flutter_project_aplication/screen/imc_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp
    (
      home: Scaffold
      (
        appBar: AppBar
        (
          title: Text('Mi Aplicación'),
          foregroundColor: Colors.white,
          backgroundColor: Colors.purple,
         
        ),
        backgroundColor: ColoresApp.background,
        body: ImcHome(),
        // 
        
      ),
    );
  }
}