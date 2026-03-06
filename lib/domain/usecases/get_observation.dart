import '../entities/observation.dart';
import '../repositories/patient_repository.dart';

class GetObservations {
  final PatientRepository repository;

  GetObservations(this.repository);

  Stream<List<Observation>> call(String patientId) {
    return repository.getObservations(patientId);
  }
}