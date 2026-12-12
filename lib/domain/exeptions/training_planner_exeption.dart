class TrainingPlannerExeption implements Exception {
  final String message;
  const TrainingPlannerExeption(this.message);

  @override
  String toString() {return 'TrainingPlannerExeption: $message';}
}

class InvalidExerciseDataExeption extends TrainingPlannerExeption {
  const InvalidExerciseDataExeption(super.message);
}