void main() {
  //variables

  //1) base var
  var title = "Hello ";
  print(title);
  //2 only for integers
  int likes = 9999;
  print(likes);
  //3 only for boleans
  bool isLiked = true;
  print(isLiked);
  //4 only for string
  String str = 'This is a string type';
  print(str);
  //5 only for double or float numbers
  double rating = 7.3;
  print(rating);
  //const
  const name = "Dilshod";
  //name = 'Jony' It's not available to change its value
  ; //Constant variables can't be assigned a value after initialization.Try removing the assignment, or remove the modifier 'const' from the
  print(name);
  //final
  final age = DateTime.now();
  print(age);
  //dynamic
  dynamic type =
      "go"; //This variable will ignore the types.So we can use for any types
  type = 23;
  type = true;
  type = 2.4;
  print(type);
}
