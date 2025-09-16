class Human {
  Human({required this.name, required int age, required double height})
    : _age = age,
      _height = height;

  final String name;
  int _age;
  double _height;

  get age => _age;
  get height => _height;
  set height(double num)=>_height=num;

  void grewUp(int years) {
    this._age += years;
  }

  Map<String, dynamic> getHumanInfo() {
    return {'name': name, 'age': _age, 'height': _height};
  }
}
