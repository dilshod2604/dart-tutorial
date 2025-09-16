import 'dart:collection';
import 'dart:convert';

void main() {
  final animals = ['cat', 'fox'];
  print(animals); // [cat, fox]
  //to add  new value we use - add()
  animals.add('bear');
  print(animals); // [cat, fox, bear]
  //to remove the value we use - remove()
  animals.remove("fox");
  print(animals); //[cat, bear] -fox is deletet
  // to add several values we use -  addAll([...])
  animals.addAll(['fox', 'rabit', 'ship', 'snake']);
  print(animals); //[cat, bear, fox, rabit]
  //to delete value by index we use - removeAt(index)
  animals.removeAt(2);
  print(animals); //[cat, bear, rabit] - fox is deleted
  // to check the value is exist in the list we use - contains(element) it return boolean true/false
  final isValueExist = animals.contains("cat");
  print(isValueExist);
  //to search value by condition we use -  where((el)=>el)
  final res = animals.where((el) => el == 'cat'); //(cat) return Iterable
  print(res);
  final resList = animals
      .where((el) => el == 'cat')
      .toList(); //[cat]  by using toList() return List
  print(resList);
  //to check how many elements exist into the List we use - length
  final totalCount = animals.length;
  print(totalCount);
  //to find elemen index we use - indexOf
  final index = animals.indexOf('cat');
  print(index);
  //asMap
  final animalsObj = animals.asMap();
  print(animalsObj); //{0: cat, 1: bear, 2: rabit}
  print(animalsObj.keys.toList()); // [0, 1, 2]
  print(animalsObj.values.toList()); //[cat, bear, rabit]
  print(animalsObj.isEmpty); //false
  print(animalsObj.hashCode);
  print(animalsObj.isNotEmpty); //true
  print(animalsObj.entries);
  //map
  final lognName = animals.map((el) => el.length >= 4);
  print(lognName);
  //to clear all values we use - clear
  // animals.clear();
  // print(animals); //[]

  //to get first element
  print(animals.first);
  // any
  final isPet = animals.any(
    (el) => el == 'cat',
  ); //returns true because the first element is 'cat'
  print(isPet);
  //cast
  final jsonData = '["cars","home","money","food"]';
  print(jsonData);
  final decodedJson = jsonDecode(jsonData);
  print(decodedJson[0].toUpperCase());
  final List<String> string = decodedJson.cast<String>();
  print(string);
  //elementAt(index) return element by index
  final animalAt2 = animals.elementAt(2);
  print(animalAt2);
  //elementAtOrNull(index)
  print(animals.elementAtOrNull(2)); //rabbit
  print(animals.elementAtOrNull(5)); //null
  //every
  final isLongerThenTwo = animals.every((el) => el.length > 2);
  print(isLongerThenTwo);
  //whereType<T>()
  final mixedList = ['car', true, 24, "cat", null];
  print(mixedList); //[car, true, 24, cat, null]
  final onlyString = mixedList.whereType<String>().toList();
  print(onlyString); //[car, cat]
  //expand
  final numbers = [1, 2, 3, 4, 5].expand((el) {
    return List.filled(el, el);
  });
  print(numbers);

  final splitedText = ['Привет мир', 'Dart это весело'].expand((el) {
    return el.split(" ");
  }).toList();
  print(splitedText);

  //illRange(start, end)
  // animals.fillRange(1, 4, "bird");
  print(animals);
  //firstWhere
  final fistElemetn = animals.firstWhere((el) => el.length < 4);
  print(fistElemetn);
  //fold
  final combine = <double>[10, 5, 4, 6.5];
  print(combine);
  final sum = combine.fold<double>(100, (previousValue, element) {
    return previousValue + element;
  });
  print(sum);
  //followedBy
  final newAnimals = animals.followedBy(['donkey', 'monkey']);
  print(newAnimals);
  //forEach
  animals.forEach((el) => el);
  print(animals);
  //getRange(1, 3);
  final range = animals.getRange(1, 3);
  print(range);
  //indexWere
  final catsIndex = animals.indexWhere((animals) {
    return animals.startsWith("sn");
  });
  print(catsIndex);
  //insert
  animals.insert(0, "horse");
  print(animals);
  //insertAll
  animals.insertAll(2, ['donkey', 'monkey']);
  print(animals);
  //join()
  final joinAnimals = animals.join(",");
  print(joinAnimals);
  //lastIndexOf
  final element = animals.lastIndexOf("bear", 3);
  print(element);
  //lastIndexWhere
  final first = animals.lastIndexWhere((el) => el.startsWith("rab"));
  print(first);
  //lastWhere
  final nums = <int>[1, 2, 3, 5, 6, 7];
  final last = nums.lastWhere((el) => el > 3);
  print(last);
  //reduce
  final total=nums.reduce((acc,el)=>acc+el);
  print(total);
  //
}
