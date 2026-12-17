import 'package:flutter_test/flutter_test.dart';
import 'package:plate_log/domain/exceptions/training_planner_exception.dart';
import 'package:plate_log/domain/models/distance_exercise.dart';
import 'package:plate_log/domain/models/exercise_volume.dart';

void main() {
  group('DistanceExercise - valid behavior and state updates', () {
    test('creates exercise, trims name, and calculates volume in kilometers', () {
      final exercise = DistanceExercise(
        name: '  Morning Run  ',
        time: const Duration(minutes: 25, seconds: 30),
        distance: 5.0,
      );

      expect(exercise.name, 'Morning Run');
      expect(exercise.time, const Duration(minutes: 25, seconds: 30));
      expect(exercise.distance, 5.0);
      expect(
        exercise.calculateVolume(),
        ExerciseVolume(value: 5.0, unit: VolumeUnit.kilometers),
      );
    });

    test('renames exercise and trims whitespace', () {
      final exercise = DistanceExercise(
        name: 'Run',
        time: const Duration(minutes: 20),
        distance: 4.0,
      );

      exercise.rename('  Interval Run  ');

      expect(exercise.name, 'Interval Run');
    });

    test('updateParameters updates only provided fields and keeps others intact', () {
      final exercise = DistanceExercise(
        name: 'Tempo Run',
        time: const Duration(minutes: 30),
        distance: 6.0,
      );

      exercise.updateParameters(distance: 8.0);
      expect(exercise.time, const Duration(minutes: 30));
      expect(exercise.distance, 8.0);
      expect(
        exercise.calculateVolume(),
        ExerciseVolume(value: 8.0, unit: VolumeUnit.kilometers),
      );

      exercise.updateParameters(time: const Duration(minutes: 40));
      expect(exercise.time, const Duration(minutes: 40));
      expect(exercise.distance, 8.0);
    });
  });

  group('DistanceExercise - pace and speed calculations', () {
    test('calculates average pace (min/km) and speed (km/h) accurately', () {
      final tenKm = DistanceExercise(
        name: '10K Run',
        time: const Duration(minutes: 50),
        distance: 10.0,
      );

      expect(tenKm.calculatePaceMinPerKm(), closeTo(5.0, 0.001));
      expect(tenKm.calculateSpeedKmh(), closeTo(12.0, 0.001));

      final fiveKm = DistanceExercise(
        name: '5K Fast Run',
        time: const Duration(minutes: 22, seconds: 30),
        distance: 5.0,
      );

      expect(fiveKm.calculatePaceMinPerKm(), closeTo(4.5, 0.001));
      expect(fiveKm.calculateSpeedKmh(), closeTo(13.33, 0.01));
    });
  });

  group('DistanceExercise - validation and custom exceptions', () {
    test('throws InvalidExerciseDataException for blank name', () {
      expect(
        () => DistanceExercise(
          name: '   ',
          time: const Duration(minutes: 10),
          distance: 2.0,
        ),
        throwsA(isA<InvalidExerciseDataException>()),
      );
    });

    test('throws InvalidExerciseDataException for invalid distance values', () {
      for (final invalidDistance in [
        0.0,
        -5.0,
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        expect(
          () => DistanceExercise(
            name: 'Run',
            time: const Duration(minutes: 10),
            distance: invalidDistance,
          ),
          throwsA(
            isA<InvalidExerciseDataException>().having(
              (e) => e.message,
              'message',
              'Distance must be a finite positive value!',
            ),
          ),
        );
      }
    });

    test('throws InvalidExerciseDataException for duration shorter than 1 second', () {
      for (final invalidDuration in [
        Duration.zero,
        const Duration(seconds: -10),
        const Duration(milliseconds: 500),
      ]) {
        expect(
          () => DistanceExercise(
            name: 'Run',
            time: invalidDuration,
            distance: 5.0,
          ),
          throwsA(
            isA<InvalidExerciseDataException>().having(
              (e) => e.message,
              'message',
              'Duration must be at least 1 second!',
            ),
          ),
        );
      }
    });

    test('keeps previous state unchanged when updateParameters throws exception', () {
      final exercise = DistanceExercise(
        name: 'Easy Run',
        time: const Duration(minutes: 20),
        distance: 4.0,
      );

      expect(
        () => exercise.updateParameters(
          time: const Duration(minutes: 30),
          distance: -2.0,
        ),
        throwsA(isA<InvalidExerciseDataException>()),
      );
      expect(exercise.time, const Duration(minutes: 20));
      expect(exercise.distance, 4.0);

      expect(
        () => exercise.updateParameters(
          time: const Duration(milliseconds: 500),
          distance: 6.0,
        ),
        throwsA(isA<InvalidExerciseDataException>()),
      );
      expect(exercise.time, const Duration(minutes: 20));
      expect(exercise.distance, 4.0);
    });

    test('keeps previous name unchanged when rename receives blank string', () {
      final exercise = DistanceExercise(
        name: 'Trail Run',
        time: const Duration(minutes: 35),
        distance: 6.0,
      );

      expect(
        () => exercise.rename('   '),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(exercise.name, 'Trail Run');
    });
  });
}