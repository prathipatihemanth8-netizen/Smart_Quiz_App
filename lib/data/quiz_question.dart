import 'package:smart_quiz_app/models/question.dart';


const List<Question> quizQuestions = [
  Question(
    questionText: 'Which data type is used to store whole numbers in C++?',
    options: ['float', 'int', 'char', 'double'],
    correctAnswerIndex: 1,
    explanation: 'The int data type stores whole numbers.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which symbol terminates a statement in C++?',
    options: [':', '.', ';', ','],
    correctAnswerIndex: 2,
    explanation: 'A semicolon terminates a C++ statement.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which loop executes at least once?',
    options: ['for', 'while', 'do-while', 'foreach'],
    correctAnswerIndex: 2,
    explanation: 'A do-while loop executes its body before checking the condition.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which keyword is used to define a class in C++?',
    options: ['struct', 'class', 'object', 'define'],
    correctAnswerIndex: 1,
    explanation: 'The class keyword defines a class in C++.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which operator is used to get the address of a variable?',
    options: ['*', '&', '%', '#'],
    correctAnswerIndex: 1,
    explanation: 'The & operator returns the address of a variable.',
    difficulty: 'Medium',
  ),
  Question(
    questionText: 'What is the first index of an array in C++?',
    options: ['0', '1', '-1', '2'],
    correctAnswerIndex: 0,
    explanation: 'C++ arrays use zero-based indexing.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which OOP concept allows a class to acquire properties of another class?',
    options: ['Encapsulation', 'Inheritance', 'Polymorphism', 'Abstraction'],
    correctAnswerIndex: 1,
    explanation: 'Inheritance allows a class to acquire features from another class.',
    difficulty: 'Medium',
  ),
  Question(
    questionText: 'What is a constructor?',
    options: [
      'A destructor',
      'A normal variable',
      'A special member function',
      'An operator'
    ],
    correctAnswerIndex: 2,
    explanation: 'A constructor is a special member function called when an object is created.',
    difficulty: 'Medium',
  ),
  Question(
    questionText: 'Which keyword is used for exception handling in C++?',
    options: ['try', 'check', 'error', 'catchall'],
    correctAnswerIndex: 0,
    explanation: 'The try block contains code that may throw an exception.',
    difficulty: 'Medium',
  ),
  Question(
    questionText: 'Which data structure follows LIFO?',
    options: ['Queue', 'Stack', 'Array', 'Tree'],
    correctAnswerIndex: 1,
    explanation: 'A stack follows Last In, First Out.',
    difficulty: 'Easy',
  ),
  Question(
    questionText: 'Which algorithm design technique divides a problem into smaller subproblems?',
    options: ['Greedy', 'Divide and Conquer', 'Brute Force', 'Backtracking'],
    correctAnswerIndex: 1,
    explanation: 'Divide and Conquer breaks a problem into smaller subproblems.',
    difficulty: 'Medium',
  ),
  Question(
    questionText: 'What is the time complexity of binary search?',
    options: ['O(n)', 'O(n²)', 'O(log n)', 'O(1)'],
    correctAnswerIndex: 2,
    explanation: 'Binary search repeatedly halves the search space, giving O(log n) time.',
    difficulty: 'Medium',
  ),
];