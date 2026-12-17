import '../exceptions/training_planner_exception.dart';
import 'exercise.dart';
import 'exercise_volume.dart';

final class DistanceExercise extends Exercise {
  Duration _time;
  double _distance; // in kilometers

  DistanceExercise({
    required super.name,
    required Duration time,
    required double distance,
  }) : _time = _validatePositiveDuration(time),
       _distance = _validatePositiveDouble(distance);

  Duration get time => _time;
  double get distance => _distance;

  void updateParameters({Duration? time, double? distance}) {
    final nextTime = time != null ? _validatePositiveDuration(time) : _time;
    final nextDistance =
        distance != null ? _validatePositiveDouble(distance) : _distance;

    _time = nextTime;
    _distance = nextDistance;
  }

  @override
  ExerciseVolume calculateVolume() => ExerciseVolume(
    value: _distance,
    unit: VolumeUnit.kilometers,
  );

  /// Average pace in minutes per kilometer (min/km).
  double calculatePaceMinPerKm() => (_time.inSeconds / 60.0) / _distance;

  /// Average speed in kilometers per hour (km/h).
  double calculateSpeedKmh() => _distance / (_time.inSeconds / 3600.0);

  static double _validatePositiveDouble(double value) {
    if (!value.isFinite || value <= 0) {
      throw const InvalidExerciseDataException(
        'Distance must be a finite positive value!',
      );
    }
    return value;
  }

  static Duration _validatePositiveDuration(Duration value) {
    if (value.inSeconds <= 0) {
      throw const InvalidExerciseDataException(
        'Duration must be at least 1 second!',
      );
    }
    return value;
  }
}