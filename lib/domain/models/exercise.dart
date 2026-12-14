import '../exceptions/training_planner_exception.dart';

abstract class Exercise {
  String _name;
  
  Exercise({required String name}) : _name = _validateName(name);

  String get name {return _name;}

  void rename(String newName) {
    _name = _validateName(newName);
  }

  static String _validateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw const InvalidExerciseDataException('Exercise name cannot be empty.');
    }
    return trimmed;
  }

  double calculateVolume();
  String getSummary();
}