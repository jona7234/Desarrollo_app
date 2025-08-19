void main() {
  Persona p = new Persona(
    nombre: 'jonathan',
    apellido: 'puello',
    edad: 24,
    email: 'jona@hotmail.com',
  );
  print(p);
  Animal a = new Animal(
    raza: 'labrador',
    propietario: 'yo',
    fechanacimiento: '21-08-23',
    vacunas: 'el de la rabia',
  );
  print(a);
  
  var animal = Animal(raza:'pug',propietario:'tu');
  print (animal);
}

//clase persona
class Persona {
  String nombre;
  String apellido;
  int edad;
  String email;

  Persona({
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.email,
  }) {}
}

class Animal {
  String raza;
  String propietario;
  String fechanacimiento;
  String vacunas;

  Animal({
    required this.raza,
    required this.propietario,
    required this.fechanacimiento,
    required this.vacunas,
  });
  @override
  String toString() {
    return 'Animal(nombre: $raza, edad: $propietario)';
  }
}

void saludoPersonalizado(String nombre) =>
    print('\n nos alegra verte de nuevo');
