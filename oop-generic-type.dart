void main() {
  final user = LocalStorage<String>(
    email: 'dima.dev26@gmail.com',
    password: 'dfd2604',
  );
  print(user.login('dfd2604', 'dima.dev26@gmail.com'));
  
}

class LocalStorage<T> {
  LocalStorage({required this.email, required this.password});
  T email;
  T password;
  static String refeshToken = "dima260403";
  static String token = "gdfu@bdjdj!kkkd6783";

  Map login(T password, T email) {
    if (password == this.password) {
      return {'accessToken': token, 'refreshToken': refeshToken};
    } else {
      return {'message': "Invalid password"};
    }
  }

  void refesh(T value) {
    value = value;
  }
}
