void main(List<String> args) {
  double bill = 29.99;
  int percentaje = 20;
  int people = 2;

  double total = bill * (percentaje / 100) + bill;  
  String pay = (total / people).toStringAsFixed(2);
  print("El total de la cuenta es de ${total.toStringAsFixed(2)} al haber $people cada uno paga $pay");
}
