import '../exceptions/training_planner_exception.dart';
import 'exercise.dart';
import 'exercise_volume.dart';

final class StrengthExercise extends Exercise {
  int _sets;
  int _reps;
  double _weight;

  StrengthExercise({
    required super.name,
    required int sets,
    required int reps,
    required double weight,
  }) : _sets = _validatePositiveInt(sets, 'Sets'),
       _reps = _validatePositiveInt(reps, 'Reps'),
       _weight = _validateNonNegativeDouble(weight, 'Weight');

  int get sets => _sets;
  int get reps => _reps;
  double get weight => _weight;

  void updateParameters({int? sets, int? reps, double? weight}) {
    final nextSets =
        sets != null ? _validatePositiveInt(sets, 'Sets') : _sets;
    final nextReps =
        reps != null ? _validatePositiveInt(reps, 'Reps') : _reps;
    final nextWeight = weight != null
        ? _validateNonNegativeDouble(weight, 'Weight')
        : _weight;

    _sets = nextSets;
    _reps = nextReps;
    _weight = nextWeight;
  }

  @override
  ExerciseVolume calculateVolume() => ExerciseVolume(
    value: _sets * _reps * _weight,
    unit: VolumeUnit.kilograms,
  );

  /// Estimates one-rep max using the Brzycki formula for 1-8 reps.
  /// Returns null when reps exceed 8 or weight is 0.
  double? estimateOneRepMax() {
    if (_reps > 8 || _weight == 0) {
      return null;
    }
    return _weight * (36 / (37 - _reps));
  }

  static int _validatePositiveInt(int value, String fieldName) {
    if (value <= 0) {
      throw InvalidExerciseDataException('$fieldName must be greater than 0.');
    }
    return value;
  }

  static double _validateNonNegativeDouble(double value, String fieldName) {
    if (!value.isFinite || value < 0) {
      throw InvalidExerciseDataException(
        '$fieldName must be a finite non-negative value.',
      );
    }
    return value;
  }
}