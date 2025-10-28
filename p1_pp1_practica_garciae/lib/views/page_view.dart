import 'package:flutter/material.dart';
import '../controllers/primos_controller.dart';
import '../widgets/input_numero.dart';
import '../widgets/boton_calcular.dart';

class PaginaView extends StatefulWidget {
  @override
  State<PaginaView> createState() => _PaginaViewState();
}

class _PaginaViewState extends State<PaginaView> {
  final TextEditingController numero1Controller = TextEditingController();
  final TextEditingController numero2Controller = TextEditingController();
  final PrimosController primosController = PrimosController();

  void calcular(BuildContext context) {
    final n1 = numero1Controller.text;
    final n2 = numero2Controller.text;

    final resultado = primosController.verificar(n1, n2);

    Navigator.pushNamed(context, '/resultado', arguments: resultado);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Primos Relativos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            InputNumero(label: 'Número 1', controller: numero1Controller),
            InputNumero(label: 'Número 2', controller: numero2Controller),
            const SizedBox(height: 20),
            BotonCalcular(
              onPressed: () => calcular(context),
              texto: 'Verificar Primos Relativos',
            ),
          ],
        ),
      ),
    );
  }
}
