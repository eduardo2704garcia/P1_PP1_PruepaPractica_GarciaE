import '../models/primos_model.dart';

class PrimosController {
  String verificar(String n1, String n2) {
    if (n1.isEmpty || n2.isEmpty) {
      return 'Error: Todos los campos deben ser llenados.';
    }

    final num1 = int.tryParse(n1);
    final num2 = int.tryParse(n2);

    if (num1 == null || num2 == null || num1 <= 0 || num2 <= 0) {
      return 'Error: Ingrese solo numeros enteros positivos.';
    }

    final modelo = PrimosModel(num1, num2);
    final resultado = modelo.verificarPrimosRelativos();

    if (resultado == 1) {
      return 'Los numeros $num1 y $num2 son primos relativos (devuelve 1).';
    } else {
      return 'Los numeros $num1 y $num2 no son primos relativos (devuelve 0).';
    }
  }
}
