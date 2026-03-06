import '../entities/observation.dart';
import '../repositories/patient_repository.dart';

class AddObservation {
  final PatientRepository repository;

  AddObservation(this.repository);

  Future<void> call(String patientId, Observation observation) {
    return repository.addObservation(patientId, observation);
  }
}