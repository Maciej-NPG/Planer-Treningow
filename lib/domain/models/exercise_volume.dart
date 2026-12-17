import '../exceptions/training_planner_exception.dart';

enum VolumeUnit {
  kilograms,
  kilometers,
}

final class ExerciseVolume {
  final double value;
  final VolumeUnit unit;

  ExerciseVolume({
    required this.value,
    required this.unit,
  }) {
    if (!value.isFinite || value < 0) {
      throw const InvalidExerciseDataException(
        'Volume value must be a finite non-negative number.',
      );
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExerciseVolume && value == other.value && unit == other.unit;

  @override
  int get hashCode => Object.hash(value, unit);

  @override
  String toString() => 'ExerciseVolume(value: $value, unit: ${unit.name})';
}