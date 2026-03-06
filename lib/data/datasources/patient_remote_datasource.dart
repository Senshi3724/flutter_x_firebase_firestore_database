import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/obsevation_model.dart';
import '../models/patient_model.dart';

class PatientRemoteDataSource {
  final FirebaseFirestore firestore;

  PatientRemoteDataSource(this.firestore);

  Future<void> addPatient(PatientModel patient) async {
    await firestore.collection('patients').add(patient.toMap());
  }

  Stream<List<PatientModel>> getPatients() {
    return firestore.collection('patients').snapshots().map(
          (snapshot) {
        return snapshot.docs.map((doc) {
          return PatientModel.fromFirestore(doc.id, doc.data());
        }).toList();
      },
    );
  }
  Future<void> addObservation(String patientId, ObservationModel observation) async {
    await firestore
        .collection('patients')
        .doc(patientId)
        .collection('observations')
        .add(observation.toMap());
  }

  Stream<List<ObservationModel>> getObservations(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('observations')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ObservationModel.fromFirestore(doc.id, doc.data());
      }).toList();
    });
  }
}