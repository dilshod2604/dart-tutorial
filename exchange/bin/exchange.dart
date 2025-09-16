import "dart:convert";

import "package:http/http.dart" as http;

Future<void> main(List<String> arguments) async {
  if (arguments.length > 3) {
    print('Uncorrect format:Must be like: EUR RUB 1000');
    return;
  }
  final from = arguments[0];
  final to = arguments[1];
  if (double.tryParse(arguments[2]) == null) {
    print('The  amount should be a number');
    return;
  }
  final amount = double.parse(arguments[2]);

  final result = await http.get(
    Uri(
      scheme: "https",
      host: "api.exchangerate.host",
      path: "convert",
      queryParameters: {
        'from': from,
        'to': to,
        'amount': amount.toString(),
        'access_key': '5660697d9a733ff7abf18d4068e5cde6',
      },
    ),
  );
  final data = JsonDecoder().convert(result.body);
  final res = data['result'];
  print("From:$from => to:$to amount:$amount: Result:$res ");
}
