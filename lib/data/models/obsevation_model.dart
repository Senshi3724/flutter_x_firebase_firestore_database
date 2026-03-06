import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/observation.dart';

class ObservationModel extends Observation {
  ObservationModel({
    required super.id,
    required super.type,
    required super.value,
    required super.unit,
    required super.issued,
  });

  factory ObservationModel.fromFirestore(String id, Map<String, dynamic> json) {
    return ObservationModel(
      id: id,
      type: json['type'],
      value: json['value'],
      unit: json['unit'],
      issued: (json['issued'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'value': value,
      'unit': unit,
      'issued': FieldValue.serverTimestamp(),
    };
  }
}