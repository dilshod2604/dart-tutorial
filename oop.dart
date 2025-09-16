void main() {
  final dima = Human(name: "Dima", age: 22, height: 180.5);
  final jony = Human(name: "Jony", age: 20, height: 155);
  print(dima.getInfo());
  print(dima.getBirthYear(2025));
  print(dima.grewUp(3));
  print(dima.isHigherThan(jony));
  final Dilshod = Cook(name: "Dilshod", age: 25, height: 170.5, level: 5);
  print(Dilshod);
  print(Dilshod.getInfo());
}

class Human {
  Human({required this.name, required this.age, required this.height});
  final String name;
  int age;
  double height;
  Map<String, dynamic> getInfo() {
    return {'name': name, 'age': age, 'height': height};
  }

  int grewUp(int year) {
    return age += year;
  }

  int getBirthYear(cuurentYear) {
    return cuurentYear - age;
  }

  bool isHigherThan(Human person) {
    return height > person.height;
  }

  @override
  String toString() {
    return 'Name: $name; Age: $age; Height:$height';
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
