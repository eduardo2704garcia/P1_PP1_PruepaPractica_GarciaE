import 'package:flutter/material.dart';
import 'package:p1_pp1_practica_garciae/views/page_view.dart';
import 'package:p1_pp1_practica_garciae/views/resultado_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Primos Relativos',
      theme: ThemeData(primarySwatch: Colors.yellow),
      initialRoute: '/',
      routes: {
        '/': (context) => PaginaView(),
        '/resultado': (context) => ResultadoView(),
      },
    );
  }
}
