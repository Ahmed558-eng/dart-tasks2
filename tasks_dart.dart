// ---------------- Task 1: Personal Greeting ----------------
void printWelcome(String name, int age) {
  print('Welcome $name! You are $age years old.');
}

bool isAdult(int age) => age >= 18;

// ---------------- Task 2: Mini Calculator ----------------
double add(double a, double b) => a + b;

double subtract(double a, double b) => a - b;

double multiply(double a, double b) => a * b;

/// Returns null when dividing by zero.
double? divide(double a, double b) {
  if (b == 0) {
    print('Error: cannot divide by zero.');
    return null;
  }
  return a / b;
}

// ---------------- Task 3: Shopping Bill Calculator ----------------
double calculateTotal({
  required double subtotal,
  double discount = 0,
  double tax = 0,
}) {
  final discountAmount = subtotal * discount / 100;
  final afterDiscount = subtotal - discountAmount;
  final taxAmount = afterDiscount * tax / 100;
  return afterDiscount + taxAmount;
}

// ---------------- Task 4: Student Marks Analyzer ----------------
double calculateAverage(List<double> marks) {
  if (marks.isEmpty) return 0;
  final sum = marks.fold<double>(0, (total, mark) => total + mark);
  return sum / marks.length;
}

double? getHighestMark(List<double> marks) {
  if (marks.isEmpty) return null;
  double highest = marks.first;
  for (final mark in marks) {
    if (mark > highest) highest = mark;
  }
  return highest;
}

double? getLowestMark(List<double> marks) {
  if (marks.isEmpty) return null;
  double lowest = marks.first;
  for (final mark in marks) {
    if (mark < lowest) lowest = mark;
  }
  return lowest;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  return marks.where((mark) => mark >= passMark).length;
}

// ---------------- Task 5: Number Processor ----------------
int doubleNumber(int number) => number * 2; // arrow function

int squareNumber(int number) {
  return number * number;
}

List<int> processNumbers(List<int> numbers, int Function(int) operation) {
  final results = <int>[];
  for (final number in numbers) {
    results.add(operation(number));
  }
  return results;
}

// ---------------- Task 6: Student Class ----------------
class Student {
  String name;
  int age;
  double grade;

  Student(this.name, this.age, this.grade);
}

// ---------------- Task 7: Product Inventory ----------------
class Product {
  String name;
  double price;
  int quantity;
  String category;

  Product({
    required this.name,
    required this.price,
    required this.quantity,
    this.category = 'General',
  });
}

// ---------------- main ----------------
void main() {
  print('--- Task 1 ---');
  printWelcome('Ahmed', 20);
  print('Is adult: ${isAdult(20)}');
  printWelcome('Sara', 15);
  print('Is adult: ${isAdult(15)}');


  print('\n--- Task 2 ---');
  print('add(10, 5) = ${add(10, 5)}');
  print('subtract(10, 5) = ${subtract(10, 5)}');
  print('multiply(10, 5) = ${multiply(10, 5)}');
  print('divide(10, 5) = ${divide(10, 5)}');
  print('divide(10, 0) = ${divide(10, 0)}');
  print('add(2.5, 3.5) = ${add(2.5, 3.5)}');

  print('\n--- Task 3 ---');
  print(calculateTotal(subtotal: 1000)); // 1000.0
  print(calculateTotal(subtotal: 1000, discount: 10)); // 900.0
  print(calculateTotal(subtotal: 1000, discount: 10, tax: 14)); // 1026.0
  print(calculateTotal(subtotal: 500, tax: 5)); // 525.0

  print('\n--- Task 4 ---');
  final marks = <double>[85, 42, 67, 90, 49.5, 73, 50];
  print('Average: ${calculateAverage(marks).toStringAsFixed(2)}');
  print('Highest: ${getHighestMark(marks)}');
  print('Lowest: ${getLowestMark(marks)}');
  print('Passed (>= 50): ${countPassedStudents(marks)}');
  print('Passed (>= 70): ${countPassedStudents(marks, passMark: 70)}');

  final emptyMarks = <double>[];
  print('Empty list -> average: ${calculateAverage(emptyMarks)}, '
      'highest: ${getHighestMark(emptyMarks)}, '
      'lowest: ${getLowestMark(emptyMarks)}, '
      'passed: ${countPassedStudents(emptyMarks)}');

  print('\n--- Task 5 ---');
  final numbers = [1, 2, 3, 4, 5];
  print(processNumbers(numbers, doubleNumber)); // [2, 4, 6, 8, 10]
  print(processNumbers(numbers, squareNumber)); // [1, 4, 9, 16, 25]
  print(processNumbers([], doubleNumber)); // []

  print('\n--- Task 6 ---');
  final students = [
    Student('Ahmed', 20, 85.5),
    Student('Sara', 19, 92),
    Student('Omar', 21, 74.25),
  ];
  for (final student in students) {
    print('Name: ${student.name}, Age: ${student.age}, '
        'Grade: ${student.grade}');
  }

  print('\n--- Task 7 ---');
  final products = [
    Product(name: 'Laptop', price: 25000, quantity: 5, category: 'Electronics'),
    Product(name: 'Notebook', price: 30, quantity: 100),
    Product(name: 'Mouse', price: 450.5, quantity: 20, category: 'Electronics'),
  ];
  for (final product in products) {
    print('Name: ${product.name}, Price: ${product.price}, '
        'Quantity: ${product.quantity}, Category: ${product.category}');
  }
}
