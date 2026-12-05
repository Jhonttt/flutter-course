// import 'package:exercises2_dart/exercises2_dart.dart' as exercises2_dart;

import 'dart:io';

void main(List<String> arguments) {
  print("Introduce un número: ");
  int number = int.parse(stdin.readLineSync()!);
  
  switch (number) {
    case < 0: print("Negativo"); 
    case > 0: print("Positivo"); 
    default: print("Cero"); 
  }
}
