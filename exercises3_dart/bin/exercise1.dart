void main(List<String> arguments) {
  List<int> numbers = [1, 2, 3, 4, 5, 6];
  int total = 0;
  
  numbers.forEach((number) {
    if (number % 2 == 0) total+= number;
  });

  print("La suma de los números pares es: $total");
}
