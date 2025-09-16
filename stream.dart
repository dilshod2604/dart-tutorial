import 'dart:math';

Stream<String> messageStream() async* {
  final id = Random().nextInt(1000);
  print('The Canel №$id is created');
  yield 'Hi';
  await Future.delayed(Duration(seconds: 2));
  yield "It's so long we didn't see each other";
  await Future.delayed(Duration(seconds: 3));
  yield 'How are you?';
}

void main() {
  final stream = messageStream().asBroadcastStream();
  final sub1 = stream.listen((value) {
    print(value);
  });
  final sub2 = stream.listen((value) {
    print(value);
  });
  stream.last.then((_) => {sub1.cancel(), sub2.cancel()});
}
