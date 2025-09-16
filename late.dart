import 'dart:math';

void main() {
  final dima = User(name: 'Dima', height: 160.6, weight: 74);
  print(dima.bmi.ceil());
  final message = Message();
  message.message = "hi";
  message.printMessage();
}

class User {
  User({required this.name, required this.height, required this.weight}) {
    bmi = weight / pow(height, 2);
  }
  String name;
  double height;
  double weight;
  late double bmi;
}

class Message {
  late String message;

  void printMessage() {
    print(message); // Ошибка! `message` не была инициализирована.
  }
}
