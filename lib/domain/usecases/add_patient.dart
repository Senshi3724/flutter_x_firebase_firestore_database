import '../entities/patients.dart';
import '../repositories/patient_repository.dart';

class AddPatient {
  final PatientRepository repository;

  AddPatient(this.repository);

  Future<void> call(Patient patient) {
    return repository.addPatient(patient);
  }
}