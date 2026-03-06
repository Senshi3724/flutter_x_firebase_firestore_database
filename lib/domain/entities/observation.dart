class Observation {
  final String id;
  final String type;
  final String value;
  final String unit;
  final DateTime issued;

  Observation({
    required this.id,
    required this.type,
    required this.value,
    required this.unit,
    required this.issued,
  });
}