abstract class Pontuacao {
  void calcularPontos(); // para dizem que é uma função escondidada 
  void devolveColocacao(); // e saber que é um guia, interface.
}

class Volei extends Esporte implements Pontuacao {

  Volei(super.time);

  @override
  void calcularPontos() {
    // TODO: implement calcularPontos
  }

  @override
  void devolveColocacao() {
    // TODO: implement devolveColocacao
  }
}

abstract class Esporte {
  String time;

  Esporte(this.time);
}