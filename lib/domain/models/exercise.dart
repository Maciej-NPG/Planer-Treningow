import '../exeptions/training_planner_exeption.dart';

abstract class Exercise {
  String _name;
  
  Exercise({required String name}) : _name = _valdateName(name);

  String get name {return _name;}

  void rename(String newName) {
    _name = _valdateName(newName);
  }

  static String _valdateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw const InvalidExerciseDataExeption('Exercise name cannot be empty.');
    }
    return trimmed;
  }

  double calculateVolume();
  String getSummary();
}