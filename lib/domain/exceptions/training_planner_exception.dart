class TrainingPlannerException implements Exception {
  final String message;
  const TrainingPlannerException(this.message);

  @override
  String toString() {return 'TrainingPlannerExeption: $message';}
}

class InvalidExerciseDataException extends TrainingPlannerException {
  const InvalidExerciseDataException(super.message);
}