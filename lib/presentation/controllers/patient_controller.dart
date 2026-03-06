import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../domain/entities/patients.dart';
import '../../domain/usecases/add_patient.dart';
import '../../domain/usecases/get_patients.dart';

class PatientController extends GetxController {
  final AddPatient addPatient;
  final GetPatients getPatients;

  PatientController({
    required this.addPatient,
    required this.getPatients,
  });

  var isLoading = false.obs;
  var patients = <Patient>[].obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    listenPatients();
  }

  void listenPatients() {
    isLoading.value = true;

    getPatients().listen(
          (data) {
        patients.value = data;
        isLoading.value = false;
      },
      onError: (e) {
        error.value = e.toString();
        isLoading.value = false;
      },
    );
  }

  Future<void> addNewPatient(Patient patient) async {
    try {
      isLoading.value = true;
      await addPatient(patient);
      isLoading.value = false;
    } catch (e) {
      error.value = e.toString();
      isLoading.value = false;
    }
  }
}