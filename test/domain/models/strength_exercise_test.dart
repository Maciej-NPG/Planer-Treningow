import 'package:flutter_test/flutter_test.dart';
import 'package:plate_log/domain/exceptions/training_planner_exception.dart';
import 'package:plate_log/domain/models/strength_exercise.dart';

void main() {
  group('StrengthExercise - valid behavior and state updates', () {
    test('creates exercise, trims name, and calculates volume correctly', () {
      final exercise = StrengthExercise(
        name: '  Bench Press  ',
        sets: 4,
        reps: 8,
        weight: 80.0,
      );

      expect(exercise.name, 'Bench Press');
      expect(exercise.sets, 4);
      expect(exercise.reps, 8);
      expect(exercise.weight, 80.0);
      expect(exercise.calculateVolume(), 2560.0);
      expect(
        exercise.getSummary(),
        'Bench Press: 4 sets of 8 reps at 80.0 kg',
      );
    });

    test('allows zero weight for exercises without external load', () {
      final pushUps = StrengthExercise(
        name: 'Push-ups',
        sets: 3,
        reps: 15,
        weight: 0.0,
      );

      expect(pushUps.weight, 0.0);
      expect(pushUps.calculateVolume(), 0.0);
    });

    test('renames exercise and trims whitespace', () {
      final exercise = StrengthExercise(
        name: 'Squat',
        sets: 3,
        reps: 10,
        weight: 100.0,
      );

      exercise.rename('  Barbell Back Squat  ');

      expect(exercise.name, 'Barbell Back Squat');
    });

    test('updateParameters updates only provided fields and keeps others intact', () {
      final exercise = StrengthExercise(
        name: 'Deadlift',
        sets: 3,
        reps: 5,
        weight: 120.0,
      );

      exercise.updateParameters(weight: 125.0);

      expect(exercise.sets, 3);
      expect(exercise.reps, 5);
      expect(exercise.weight, 125.0);
      expect(exercise.calculateVolume(), 1875.0);
    });
  });

  group('StrengthExercise - one rep max estimation', () {
    test('returns exact weight when reps equal 1', () {
      final exercise = StrengthExercise(
        name: 'Squat',
        sets: 1,
        reps: 1,
        weight: 140.0,
      );

      expect(exercise.estimateOneRepMax(), 140.0);
      expect(exercise.oneRepMax(), 'Estimated one rep max: 140.0 kg');
    });

    test('calculates 1RM using Brzycki formula for 1-8 rep range', () {
      final fiveReps = StrengthExercise(
        name: 'Bench Press',
        sets: 3,
        reps: 5,
        weight: 100.0,
      );
      final eightReps = StrengthExercise(
        name: 'Bench Press',
        sets: 3,
        reps: 8,
        weight: 100.0,
      );

      expect(fiveReps.estimateOneRepMax(), 112.5);
      expect(fiveReps.oneRepMax(), 'Estimated one rep max: 112.5 kg');
      expect(eightReps.estimateOneRepMax(), closeTo(124.14, 0.01));
    });

    test('returns null and guidance message when reps exceed 8 or weight is 0', () {
      final highReps = StrengthExercise(
        name: 'Bench Press',
        sets: 3,
        reps: 9,
        weight: 80.0,
      );
      final bodyweightOnly = StrengthExercise(
        name: 'Pull-ups',
        sets: 3,
        reps: 5,
        weight: 0.0,
      );

      expect(highReps.estimateOneRepMax(), isNull);
      expect(
        highReps.oneRepMax(),
        'To estimate one rep max use 1-8 rep range with weight > 0.',
      );
      expect(bodyweightOnly.estimateOneRepMax(), isNull);
    });
  });

  group('StrengthExercise - validation and custom exceptions', () {
    test('throws InvalidExerciseDataException for invalid constructor arguments', () {
      expect(
        () => StrengthExercise(name: '   ', sets: 3, reps: 10, weight: 50.0),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(
        () => StrengthExercise(name: 'Row', sets: 0, reps: 10, weight: 50.0),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(
        () => StrengthExercise(name: 'Row', sets: 3, reps: -5, weight: 50.0),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(
        () => StrengthExercise(name: 'Row', sets: 3, reps: 10, weight: -1.0),
        throwsA(isA<InvalidExerciseDataException>()),
      );
    });

    test('keeps previous state unchanged when updateParameters throws exception', () {
      final exercise = StrengthExercise(
        name: 'Overhead Press',
        sets: 4,
        reps: 8,
        weight: 45.0,
      );

      expect(
        () => exercise.updateParameters(sets: 5, weight: -10.0),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(exercise.sets, 4);
      expect(exercise.reps, 8);
      expect(exercise.weight, 45.0);
    });

    test('keeps previous name unchanged when rename receives blank string', () {
      final exercise = StrengthExercise(
        name: 'Pull-ups',
        sets: 3,
        reps: 8,
        weight: 0.0,
      );

      expect(
        () => exercise.rename('   '),
        throwsA(isA<InvalidExerciseDataException>()),
      );

      expect(exercise.name, 'Pull-ups');
    });
  });
}