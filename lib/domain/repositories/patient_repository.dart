import '../entities/observation.dart';
import '../entities/patients.dart';

abstract class PatientRepository {
  Future<void> addPatient(Patient patient);
  Stream<List<Patient>> getPatients();
  Future<void> updatePatient(Patient patient);
  Future<void> deletePatient(String id);
  Future<void> addObservation(String patientId, Observation observation);
  Stream<List<Observation>> getObservations(String patientId);
}