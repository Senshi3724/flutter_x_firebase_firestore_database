import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/patients.dart';

class PatientModel extends Patient {
  PatientModel({
    required super.id,
    required super.name,
    required super.gender,
    required super.birthDate,
    required super.phone,
  });

  factory PatientModel.fromFirestore(String id, Map<String, dynamic> json) {
    return PatientModel(
      id: id,
      name: json['name'],
      gender: json['gender'],
      birthDate: json['birthDate'],
      phone: json['phone'],
    );
  }



  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'gender': gender,
      'birthDate': birthDate,
      'phone': phone,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}