void main(List<String> args) {
  List<String> words = [
    "dart",
    "flutter",
    "dart",
    "codigo",
    "flutter",
    "movil",
    "dart",
  ];

  Map<String, int> map = {};

  words.forEach((w) {
    if (!map.containsKey(w)) map[w] = 1;
    else map[w] = (map[w] ?? 0) + 1;
  });
  
  // Map<String, int> map = { for (var e in Set.from(words)) e : 0 };

  // words.forEach((w) {
  //   map[w] = (map[w] ?? 0) + 1;
  // });

  print(map);
}
