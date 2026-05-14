import 'dart:convert';

void main() {
  String jsonText = '''
{
  "group": "Dart",
  "students": ["Ola", "Adam", "Kasia"]
}
''';

  final data = jsonDecode(jsonText);

  print(data["group"]);

  for (String student in data["students"]) {
    print(student);
  }
}