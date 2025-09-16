void main() {
  var dima = Human(name: "Dima", age: 22, height: 180.5);
  print(dima);
  var jony = Human(name: "Jony", age: 20, height: 155);
  print(jony);
}

class Human {
  Human({required this.name, required this.age, required this.height}) {
    count++;
  }
  final String name;
  int age;
  double height;
  static int count = 0;

  @override
  String toString() {
    return '№ $count | Name: $name; Age: $age; Height:$height';
  }
}

class Cook extends Human {
  Cook({
    required super.name,
    required super.age,
    required super.height,
    required this.level,
  });
  int level;

  @override
  String toString() {
    return super.toString() + ' ' + 'level:$level';
  }
}
