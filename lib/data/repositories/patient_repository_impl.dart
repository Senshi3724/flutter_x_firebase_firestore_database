import 'package:patienfirebaseflutter/domain/entities/observation.dart';

import '../../domain/entities/patients.dart';
import '../../domain/repositories/patient_repository.dart';
import '../datasources/patient_remote_datasource.dart';
import '../models/obsevation_model.dart';
import '../models/patient_model.dart';

class PatientRepositoryImpl implements PatientRepository {
  final PatientRemoteDataSource remote;

  PatientRepositoryImpl(this.remote);

  @override
  Future<void> addPatient(Patient patient) async {
    final model = PatientModel(
      id: '',
      name: patient.name,
      gender: patient.gender,
      birthDate: patient.birthDate,
      phone: patient.phone,
    );

    await remote.addPatient(model);
  }
  @override
  Future<void> addObservation(String patientId, Observation observation) async {
    final model = ObservationModel(
      id: '',
      type: observation.type,
      value: observation.value,
      unit: observation.unit,
      issued: observation.issued,
    );

    await remote.addObservation(patientId, model);
  }

  @override
  Stream<List<Observation>> getObservations(String patientId) {
    return remote.getObservations(patientId);
  }
  @override
  Stream<List<Patient>> getPatients() {
    return remote.getPatients();
  }

  @override
  Future<void> deletePatient(String id) {
    // TODO: implement deletePatient
    throw UnimplementedError();
  }

  @override
  Future<void> updatePatient(Patient patient) {
    // TODO: implement updatePatient
    throw UnimplementedError();
  }
}