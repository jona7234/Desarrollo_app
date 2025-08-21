void main() {
  //impresion de la parte #2
  final persona = Persona(nombre: 'Tony', edad: 25, apellido: 'stark');
  print(persona);

  //impresion de la parte #5
  final Map<String, dynamic> rawJson = {
    'nombre': 'Logan',
    'edad': 24,
    'apellido': 'wolverine',
  };

  final hero = Persona.fromJson(rawJson);
  print(hero);

  //parte #6
  final mySquare = Square(edad: 10);
  if (mySquare._edad >= 18) {
    print('es mayor de edad:${mySquare._edad}');
  }
}

// punto #1
class Persona {
  String nombre;
  int edad;
  String apellido;
  // parte #2
  Persona({required this.nombre, required this.edad, required this.apellido});

  //parte #3
  Persona.fromJson(Map<String, dynamic> json)
    : nombre = json['nombre'] ?? 'no se encuentra',
      edad = json['edad'] ?? 'no se encuentra la edad',
      apellido = json['apellido'] ?? 'no se encuentra el apellido';

  //parte #4
  @override
  String toString() {
    return 'datos de la persona: $nombre,$apellido,$edad';
  }
}

class Square {
  int _edad;

  Square({required int edad}) : assert(edad >= 18), _edad = edad;
}
