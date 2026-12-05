// import 'package:exercises1_dart/exercises1_dart.dart' as exercises1_dart;

void main(List<String> arguments) {
  // `var` infiere
  // `num` cambia entre double e int y es más eficiente
  // `dynamic` puedes ser cualquier y ningún tipo
  // `final` en tiempo de compilación y `const` en tiempo de ejecucción
  // `~/` para division entera y no tener que declararlo como double, sino como int (se trunca)
  final int year = 2026;
  String date = "2004";
  int intDate = int.parse(date);
  int age = year - intDate;
  print("Tienes $age años.");
}
