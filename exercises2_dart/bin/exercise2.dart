import 'dart:io';

void main(List<String> args) {
  int number;
  while (true) {
    print("Introduce un número entre 1-12: ");
    number = int.parse(stdin.readLineSync()!);
    if (number >= 1 && number <= 12) {
      break;
    }
    print("Error, tiene que ser entre 1-12");
  }

  switch (number) {
    case 1: print("Enero");
    case 2: print("Febrero");
    case 3: print("Marzo");
    case 4: print("Abril");
    case 5: print("Mayo");
    case 6: print("Junio");
    case 7: print("Julio");
    case 8: print("Agosto");
    case 9: print("Septiembre");
    case 10: print("Agosto");
    case 11: print("Noviembre");
    case 12: print("Diciembre");
    default: print("El número no es correcto");
  }
}