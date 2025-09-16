void main() {
  final owl = Bird();
  owl.makeSound();
}

abstract class Animal {
  void makeSound();
}

final class Bird extends Animal {
  @override
  void makeSound() {
    print("kw kw kw");
  }
}
