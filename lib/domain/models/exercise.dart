import '../exceptions/training_planner_exception.dart';
import 'exercise_volume.dart';

abstract class Exercise {
  String _name;

  Exercise({required String name}) : _name = _validateName(name);

  String get name => _name;

  void rename(String newName) {
    _name = _validateName(newName);
  }

  ExerciseVolume calculateVolume();

  static String _validateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw const InvalidExerciseDataException('Exercise name cannot be empty.');
    }
    return trimmed;
  }
}