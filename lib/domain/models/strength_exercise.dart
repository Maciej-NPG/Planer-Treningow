import '../exeptions/training_planner_exeption.dart';
import 'exercise.dart';

final class StrengthExercise extends Exercise {
  int _sets;
  int _reps;
  double _weight;

  StrengthExercise({
    required super.name,
    required int sets,
    required int reps,
    required double weight,
  }) : _sets = _validatePositiveInt(sets),
       _reps = _validatePositiveInt(reps),
       _weight = _validateNonNegativeDouble(weight);

  int get sets {return _sets;}
  int get reps {return _reps;}
  double get weight {return _weight;}

  void updateParameters({int? sets, int? reps, double? weight}){
    final nextSets = sets != null ? _validatePositiveInt(sets) : _sets;
    final nextReps = reps != null ? _validatePositiveInt(reps) : _reps;
    final nextWeight = weight != null ? _validateNonNegativeDouble(weight) : _weight;

    _sets = nextSets;
    _reps = nextReps;
    _weight = nextWeight;
  }

  @override
  double calculateVolume() {
    return _sets * _reps * _weight;
  }

  @override
  String getSummary() {
    return '$name: $_sets sets of $_reps reps at $_weight kg';
  }

  String oneRepMax() {
    if (_reps < 8){
      double max = _weight * (36 - (37 - _reps)); //calculated with Brzycki formula 
      return 'Estimated one rep max: $max';
    }else{
      return 'To estimate one rep max use 1-8 rep range.';
    }
    
  }

  static int _validatePositiveInt(int value){
    if (value <= 0){
      throw InvalidExerciseDataExeption('Positive value expected!');
    }
    return value;
  }

  static double _validateNonNegativeDouble(double value){
    if (value < 0){
      throw InvalidExerciseDataExeption('Non negative value expected!');
    }
    return value;
  }
}