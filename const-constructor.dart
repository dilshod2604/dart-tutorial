void main() {
  const per = Human(name: "Dima", age: 22, height: 180.5);
  print(per._name);
}

class Human {
  const Human({required String name, required this.age, required this.height})
    : _name = name;
  final String _name;
  final int age;
  final double height;
  get name => _name;
}
