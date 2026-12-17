import 'package:flutter_test/flutter_test.dart';
import 'package:plate_log/domain/exceptions/training_planner_exception.dart';
import 'package:plate_log/domain/models/exercise_volume.dart';

void main() {
  group('ExerciseVolume', () {
    test('supports value equality and matching hash codes', () {
      final first = ExerciseVolume(value: 100.0, unit: VolumeUnit.kilograms);
      final second = ExerciseVolume(value: 100.0, unit: VolumeUnit.kilograms);
      final differentUnit = ExerciseVolume(
        value: 100.0,
        unit: VolumeUnit.kilometers,
      );

      expect(first, second);
      expect(first.hashCode, second.hashCode);
      expect(first, isNot(differentUnit));
    });

    test('allows zero value', () {
      final volume = ExerciseVolume(value: 0.0, unit: VolumeUnit.kilograms);

      expect(volume.value, 0.0);
      expect(volume.unit, VolumeUnit.kilograms);
    });

    test('throws InvalidExerciseDataException for negative or non-finite values', () {
      for (final invalidValue in [
        -0.1,
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        expect(
          () => ExerciseVolume(value: invalidValue, unit: VolumeUnit.kilograms),
          throwsA(
            isA<InvalidExerciseDataException>().having(
              (e) => e.message,
              'message',
              'Volume value must be a finite non-negative number.',
            ),
          ),
        );
      }
    });
  });
}