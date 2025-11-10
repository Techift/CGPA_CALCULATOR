// Importing the 'dart:io' library to handle user input and output from the console.
import 'dart:io';

// The main() function is the entry point of every Dart program.
void main() {
  // A list to store all courses entered by the user.
  // Each course will be represented as a map with keys like 'name', 'unit', 'grade', and 'gradePoint'.
  List<Map<String, dynamic>> courses = [];

  // A boolean flag to keep the input loop running until the user decides to stop.
  bool addMore = true;

  print('Welcome to CGPA Calculator!\n');

  // A loop that continues to collect course details as long as the user wants.
  while (addMore) {
    // Prompt for course name
    stdout.write('Enter course name: ');
    String? name = stdin.readLineSync();

    // Prompt for course unit and convert it to an integer.
    stdout.write('Enter course unit: ');
    int? unit = int.tryParse(stdin.readLineSync() ?? '0');

    // Prompt for grade (A–F) and convert it to uppercase for consistency.
    stdout.write('Enter grade (A-F): ');
    String? grade = stdin.readLineSync()?.toUpperCase();

    // Convert the letter grade to its numeric grade point.
    int? gradePoint = getGradePoint(grade ?? '');

    // If the course unit and grade point are valid, store them in the list.
    if (unit != null && gradePoint != null) {
      courses.add({
        'name': name,
        'unit': unit,
        'grade': grade,
        'gradePoint': gradePoint
      });
    } else {
      // If invalid input is given, show an error and restart the loop.
      print('Invalid input, try again.\n');
      continue;
    }

    // Ask if the user wants to add another course.
    stdout.write('Add another course? (y/n): ');
    String? response = stdin.readLineSync();

    // Continue only if the user types 'y' or 'Y'.
    addMore = response?.toLowerCase() == 'y';
  }

  // After collecting all courses, calculate the CGPA.
  double cgpa = calculateCGPA(courses);

  // Display the final CGPA result formatted to two decimal places.
  print('\nYour CGPA is: ${cgpa.toStringAsFixed(2)} 🎯');
}

// This function maps each letter grade to its corresponding grade point (5-point scale).
int? getGradePoint(String grade) {
  switch (grade) {
    case 'A':
      return 5;
    case 'B':
      return 4;
    case 'C':
      return 3;
    case 'D':
      return 2;
    case 'E':
      return 1;
    case 'F':
      return 0;
    default:
      // Return null if the grade entered is invalid.
      return null;
  }
}

// This function calculates the overall CGPA from the list of courses.
double calculateCGPA(List<Map<String, dynamic>> courses) {
  num totalUnits = 0;    // Sum of all course units
  num totalPoints = 0;   // Sum of (grade point × course unit)

  // Loop through all courses to accumulate total units and total points.
  for (var course in courses) {
    totalUnits += course['unit'];
    totalPoints += course['unit'] * course['gradePoint'];
  }

  // Compute CGPA = total points / total units.
  // Return 0.0 if there are no courses to avoid division by zero.
  return totalUnits == 0 ? 0.0 : totalPoints / totalUnits;
}
