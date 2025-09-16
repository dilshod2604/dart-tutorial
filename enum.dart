enum Fruits {
  apple('Яблоко'),
  pear('Груша'),
  banana('Банан');

  const Fruits(this.localization);
  final String localization;
  void printName() {
    print(this.localization);
  }

  void isValid(name) {
    print(this.localization==name?"Right choice":"Ooh no!");
  }
}

void main() {
  final apple = Fruits.apple;
  final pear = Fruits.pear;
  apple.printName();
  pear.printName();
  apple.isValid("Яблоко");
}
