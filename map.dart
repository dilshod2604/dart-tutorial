
void main() {
  final prices = <String, double>{
    "cola": 15.5,
    "bread": 3,
    "cream": 5.2,
    "cake": 30,
  };
  print(prices);
  //addAll
  prices.addAll({"banana": 5, "grape": 7.5});
  print(prices);
  //length
  print(prices.length);
  //remove
  prices.remove("grape");
  print(prices);
  //containsKey
  print(prices.containsKey("bread"));
  //containsValue
  print(prices.containsValue("5"));
  //keys
  final keys = prices.keys.toList();
  print(keys);
  //values
  print(prices.values.toList());
  //addEntries
  final store = <int, String>{1: "egg", 2: "oil"};
  final products = <int, String>{3: "salt", 4: "carrot"};

  store.addEntries(products.entries);
  print(store);
  //entries
  print(prices.entries.toList());
  //map
  final newPrice = prices.map((key, value) {
    return MapEntry(key, value + 5);
  });
  print(newPrice);
  //forEach
  prices.forEach((key, value) {
    print('$key: $value');
  });
  //putIfAbsent
  prices.putIfAbsent("cherry", () => 12.5);
  prices.putIfAbsent("banana", () => 12);
  print(prices);
  //update
  prices.update("banana", (value) => 12.6);
  print(prices);
  //updateAll
  store.updateAll((k, v) => v.toUpperCase());
  print(store);
}
