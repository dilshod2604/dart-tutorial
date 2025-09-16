import 'oop-incapsulation.dart';

void main() {
  var dima = Human(name: "Dima", age: 22, height: 180.5);
  print(dima.getHumanInfo());
  print(dima.age);
  print(dima.height);
  dima.height = 2.50;
  print(dima.height);
}
