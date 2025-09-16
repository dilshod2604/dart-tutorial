import 'dart:isolate';

Future<void> main() async {
  final receivePort = ReceivePort();
  final numberList = List.generate(20, (i) => i + 1);
  final resultList = <int>[];
  var completetedIsolate = 0;
  for (var i = 0; i < 4; i++) {
    final subList = numberList.sublist(i * 5, (i + 1) * 5);
    Isolate.spawn(mathIsolate, [subList, receivePort.sendPort, i]);
  }
  await for (final data in receivePort) {
    resultList.addAll(data as List<int>);
    completetedIsolate += 1;
    if (completetedIsolate == 4) {
      print("All isolates is completed:$resultList");
      receivePort.close();
      break;
    }
  }
  print(receivePort);
}

void mathIsolate(List<Object> arg) async {
  final numbers = arg[0] as List<int>;
  final isolateNum = arg[2] as int;
  final sendPort = arg[1] as SendPort;
  final resultList = <int>[];
  await Future.delayed(Duration(seconds: 5));
  for (var number in numbers) {
    final result = number * number;
    resultList.add(result);
    print('Isolate [№$isolateNum:] ${number * number}');
  }
  sendPort.send(resultList);
  print('Isolate №$isolateNum is completed');
}
