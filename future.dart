import 'dart:async';
import 'dart:math';

void main() async {
  //wait([])
  final sec1 = makeCofee(1);
  final sec2 = makeCofee(2);
  final sec3 = makeCofee(3);
  final res = await Future.wait([sec1, sec2, sec3]);
  final totalSec = res.fold(0, (a, b) => a + b);
  print(totalSec);

  //then
  final sec4 = makeCofee(
    4,
  ).then((sec) => print(sec), onError: (err) => print(err));

  //catchError

  final sec5 = await makeCofee(
    5,
  ).then((sec) => print(sec)).catchError((error) => print(error));

  //whenComplete
  final sec6 = makeCofee(
    6,
  ).whenComplete(() => print("The orders are finished"));

  //timeout(3)
  final sec7 = makeCofee(7).timeout(Duration(seconds: 3));
  //microtask
  Future.microtask(() => print("Mirotask is completed"));
}

Future<int> makeCofee(int orderNumber) async {
  if (orderNumber == 5) {
    throw Exception("We have run out of coffee");
  }
  print("Order №$orderNumber is recieved");
  final random = Random();
  final seconds = random.nextInt(4);
  await Future.delayed(Duration(seconds: seconds));
  print('Order  №$orderNumber is prepeared in $seconds sec ');
  return seconds;
}
