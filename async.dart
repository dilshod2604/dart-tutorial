import 'dart:async';
import 'dart:math';

void main() async {
  final sec1 = await makeCofee(1);
  final sec2 = await makeCofee(2);
  print("All orders has done in ${sec1 + sec2} sec");
}

Future<int> makeCofee(int orderNumber) async {
  print("Order №$orderNumber is recieved");
  final random = Random();
  final seconds = random.nextInt(4);
  await Future.delayed(Duration(seconds: seconds));
  print('Order  №$orderNumber is prepeared in $seconds sec ');
  return seconds;
}
