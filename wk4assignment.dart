import 'dart:io';

void main() async {
  print('--- String Manipulation ---');

  String input = "Hello Dart";
  print("Original String: $input");

  // Concatenation
  String concatenated = input + " Programming";
  print("Concatenated String: $concatenated");

  // Interpolation
  String interpolated = "Length of original string: ${input.length}";
  print(interpolated);

  // Substring
  String sub = input.substring(0, 5);
  print("Substring (0-5): $sub");

  // Case conversion
  print("Uppercase: ${input.toUpperCase()}");
  print("Lowercase: ${input.toLowerCase()}");

  // Reverse string
  String reversed = input.split('').reversed.join('');
  print("Reversed: $reversed");

  // Length
  print("Length: ${input.length}");

  print('\n--- Collections ---');

  // List
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  fruits.add('Grapes');
  fruits.remove('Banana');
  print("List of fruits:");
  for (var fruit in fruits) {
    print(fruit);
  }

  // Set
  Set<int> numbers = {1, 2, 3};
  numbers.add(3); // Duplicate won't be added
  numbers.add(4);
  alphabets.add(b);
  list {name, address, state of origin}
  print("Set of numbers: $numbers");

  // Map
  Map<String, int> scores = {'Alice': 90, 'Bob': 85};
  scores['Charlie'] = 92;
  print("Scores:");
  scores.forEach((key, value) => print('$key: $value'));

  print('\n--- File Handling ---');
  String inputFile = 'input.txt';
  String outputFile = 'output.txt';

  try {
    // Reading from a file
    if (await File(inputFile).exists()) {
      String content = await File(inputFile).readAsString();
      print("Content of $inputFile:\n$content");
    } else {
      print("$inputFile does not exist. Creating file...");
      await File(inputFile).writeAsString("Initial file content.\n");
    }

    // Writing to another file
    await File(outputFile).writeAsString("Writing this line to output file.\n");
    print("Data written to $outputFile");
  } catch (e) {
    print("Error during file operations: $e");
  }

  print('\n--- Date and Time ---');

  DateTime now = DateTime.now();
  print("Current DateTime: $now");

  // Formatting date
  print("Formatted Date: ${now.toIso8601String()}");

  // Adding and subtracting days
  DateTime tomorrow = now.add(Duration(days: 1));
  DateTime yesterday = now.subtract(Duration(days: 1));
  print("Tomorrow: $tomorrow");
  print("Yesterday: $yesterday");

  // Difference between dates
  Duration diff = tomorrow.difference(yesterday);
  print("Difference in days: ${diff.inDays}");

  print('\n--- Combined Application ---');

  List<Map<String, dynamic>> entries = [];

  while (true) {
    stdout.write("Enter a string (or 'exit' to quit): ");
    String? userInput = stdin.readLineSync();
    if (userInput == null || userInput.toLowerCase() == 'exit') break;

    // String manipulation
    String reversedInput = userInput.split('').reversed.join('');
    int length = userInput.length;

    // Log entry with timestamp
    DateTime timestamp = DateTime.now();

    Map<String, dynamic> entry = {
      'original': userInput,
      'reversed': reversedInput,
      'length': length,
      'timestamp': timestamp.toIso8601String()
    };
    entries.add(entry);

    // Save to file
    try {
      await File('entries.txt').writeAsString(
          entries.map((e) => e.toString()).join('\n'),
          mode: FileMode.write);
      print("Entry saved to entries.txt");
    } catch (e) {
      print("Error saving entry: $e");
    }
  }

  print("Application terminated. Final entries:");
  entries.forEach((e) => print(e));
}

