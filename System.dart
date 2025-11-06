import 'dart:io';
import 'dart:math';


List<Map<String, dynamic>> studentRecords = [];


String getLetterGrade(int score) {

  if (score >= 90) {
    return 'A+';
  } else if (score >= 80) {
    return 'A';
  } else if (score >= 70) {
    return 'B';
  } else if (score >= 60) {
    return 'C';
  } else if (score >= 50) {
    return 'D';
  } else {
    return 'F'; 
  }
}




bool isIdUnique(String id) {

  return !studentRecords.any((record) => record['id'] == id);
}


String? getStringInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return (input != null && input.isNotEmpty) ? input.trim() : null;
}


int? getScoreInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  try {
    if (input != null) {
      int score = int.parse(input.trim());
      if (score >= 0 && score <= 100) {
        return score;
      }
    }
    print('Invalid score. Please enter a number between 0 and 100.');
    return null;
  } catch (e) {
    print('That wasn\'t a number. Try again.');
    return null;
  }
}


void addStudent() {
  print('\n--- Adding New Student ---');

  
  String? name;
  while (name == null) {
    name = getStringInput('Student Name: ');
    if (name == null) print('Name is required!');
  }

  
  String? id;
  while (id == null || !isIdUnique(id)) {
    id = getStringInput('Student ID (e.g., S101): ');
    if (id == null) {
      print('ID is required!');
    } else if (!isIdUnique(id)) {
      print('❌ Error: Student ID "$id" is already in use. Try a different one.');
      id = null;
    }
  }

  
  int? score;
  while (score == null) {
    score = getScoreInput('Student Score (0-100): ');
  }

  
  studentRecords.add({
    'name': name,
    'id': id,
    'score': score,
    'grade': getLetterGrade(score), 
  });

  print(' Record for $name added! Grade: ${getLetterGrade(score)}');
}


void displayStatistics() {
  print('\n');
  print(' Student Records Summary');


  if (studentRecords.isEmpty) {
    print('No student data has been entered yet!');
    return;
  }

  int totalStudents = studentRecords.length;
  print('Total Students: **$totalStudents**');

 
  List<int> scores = studentRecords.map<int>((record) => record['score'] as int).toList();
  
  
  int highestScore = scores.reduce(max);
  int lowestScore = scores.reduce(min);

  print('Highest Score: **$highestScore**');
  print('Lowest Score: **$lowestScore**');

 
  print('\n--- List Sorted by Score (Highest to Lowest) ---');
  

  List<Map<String, dynamic>> sortedRecords = List.from(studentRecords);
  
 
  sortedRecords.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));


  print('Name'.padRight(20) + 'ID'.padRight(15) + 'Score'.padRight(10) + 'Grade');
  print('-' * 55);
  

  for (var student in sortedRecords) {
    print('${student['name']}'.padRight(20) + 
          '${student['id']}'.padRight(15) + 
          '${student['score']}'.toString().padRight(10) + 
          '${student['grade']}');
  }
}


void main() {
  String choice = '';
  

  while (choice != '3') {
    print('\n');
    print('Student Record Manager');
  
    print('1. Add New Student Record');
    print('2. Display Statistics and Sorted List');
    print('3. Exit Program');
    stdout.write('What do you want to do? (1, 2, or 3): ');
    

    choice = stdin.readLineSync()?.trim() ?? '3';

    switch (choice) {
      case '1':
        addStudent();
        break;
      case '2':
        displayStatistics();
        break;
      case '3':
        print('Shutting down the program. Have a great day!');
        break;
      default:
        print('Oops, that\'s not a valid option. Try 1, 2, or 3.');
    }
  }
}