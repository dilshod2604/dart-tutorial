void main() {
  final per = Human(name: "Dima", age: 22, height: 180.5);
  final per2 = per.copyWith(name: "Dilshod");
  print(per2.age);
}

class Human {
  Human({required this.name, required this.age, required this.height});

  String name;
  int age;
  double height;
  Human copyWith({String? name, int? age, double? height}) {
    return Human(
      name: name ?? this.name,
      age: age ?? this.age,
      height: height ?? this.height,
    );
  }
}
