void main() {
  int likes = 9999;
  //increment
  likes = likes + 1;
  likes += 101;
  likes++;
  print(likes);
  //decrement
  likes = likes - 1;
  likes -= 101;
  likes--;
  print(likes);
  //devide
  // likes/=23;
  ////A value of type 'double' can't be assigned to a variable of type 'int'. Try changing the type of the variable, or casting the right-hand type to 'int'
  likes = (likes / 23).toInt();
  likes ~/= 23;
  double result = likes / 23;
  print(result);

  var num = 4.5;
  var res = num % 4;
  bool isValid = res == 0.5;
  print(isValid);
  isValid = res != 0.5;
  print(isValid);
}
