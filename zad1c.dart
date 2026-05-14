import 'dart:convert';

void main() {
  String jsonText = '''
{
  "product": {
    "name": "Laptop",
    "price": 3500
  }
}
''';

  final data = jsonDecode(jsonText);

  print(data["product"]["name"]);
  print(data["product"]["price"]);
}