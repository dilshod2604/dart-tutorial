void main() {
  final wolf = Wolf(age: 5);
  final tiger = Tiger(age: 4);
  wolf.makeSound();
  tiger.makeSound();
  print(wolf.age);
  print(tiger.age);
}

abstract interface class Animal {
  int get age;
  void makeSound();
}

class Wolf implements Animal {
  Wolf({required this.age});
  @override
  void makeSound() {
    print('Auuu');
  }

  @override
  final int age;
}

class Tiger implements Animal {
  Tiger({required this.age});
  @override
  void makeSound() {
    print('RRRRR!!!');
  }

  @override
  final int age;
}
