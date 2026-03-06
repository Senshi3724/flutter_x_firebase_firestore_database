import '../entities/patients.dart';
import '../repositories/patient_repository.dart';

class GetPatients {
  final PatientRepository repository;

  GetPatients(this.repository);

  Stream<List<Patient>> call() {
    return repository.getPatients();
  }
}