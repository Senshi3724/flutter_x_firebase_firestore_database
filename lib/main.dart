import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patienfirebaseflutter/domain/repositories/patient_repository.dart';
import 'package:patienfirebaseflutter/presentation/controllers/patient_controller.dart';
import 'package:patienfirebaseflutter/presentation/pages/patient_page.dart';

import 'data/datasources/patient_remote_datasource.dart';
import 'data/repositories/patient_repository_impl.dart';
import 'domain/usecases/add_patient.dart';
import 'domain/usecases/get_patients.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final remote = PatientRemoteDataSource(firestore);
  final repository = PatientRepositoryImpl(remote);

  // Injection du Repository sous son interface (Crucial pour la Clean Architecture)
  Get.put<PatientRepository>(repository);

  // Injection du Controller principal
  Get.put(
    PatientController(
      addPatient: AddPatient(Get.find<PatientRepository>()),
      getPatients: GetPatients(Get.find<PatientRepository>()),
    ),
  );

  runApp(
    GetMaterialApp(
      title: 'Patient App',
      debugShowCheckedModeBanner: false,
      home: PatientPage(),
    ),
  );
}
