abstract class Nadador {}

abstract class Croll extends Nadador {}

abstract class Pecho extends Nadador {}

abstract class Espalda extends Nadador {}

abstract class Mariposa extends Nadador {}

mixin Pechista {
  void pechista() => ('soy nadador especializado en pecho');
}

mixin Libre {
  void librista() => ('soy nadador especializado en croll');
}

mixin Espaldista {
  void espalda() => ('soy nadador especializado en espalda');
}

mixin Mariposista {
  void mariposa() => ('soy nadador especializado en mariposa');
}

class Nadador1 extends Pecho with Pechista, Libre {}

class Nadador2 extends Croll with Libre, Espaldista {}

class Nadador3 extends Espalda with Espaldista, Libre {}

class Nadador4 extends Mariposista with Mariposista, Espaldista {}

void main() {
  final nadador1 = Nadador1();
  nadador1.pechista();
  nadador1.librista();

  final nadador2 = Nadador2();
  nadador2.librista();
  nadador2.espalda();

  final nadador3 = Nadador3();
  nadador3.espalda();
  nadador3.librista();

  final nadador4 = Nadador4();
  nadador4.mariposa();
  nadador4.espalda();
}
