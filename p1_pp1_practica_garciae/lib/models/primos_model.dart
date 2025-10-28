class PrimosModel {
  final int numero1;
  final int numero2;

  PrimosModel(this.numero1, this.numero2);

  //logica
  int mcd(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  int verificarPrimosRelativos() {
    return mcd(numero1, numero2) == 1 ? 1 : 0;
  }
}
