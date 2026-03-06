import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../domain/entities/observation.dart';
import '../../domain/usecases/add_observation.dart';
import '../../domain/usecases/get_observation.dart';

class PatientDetailController extends GetxController {
  final AddObservation addObservation;
  final GetObservations getObservations;

  final String patientId;

  PatientDetailController({
    required this.patientId,
    required this.addObservation,
    required this.getObservations,
  });

  var observations = <Observation>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    listenObservations();
  }

  void listenObservations() {
    isLoading.value = true;

    getObservations(patientId).listen(
          (data) {
        observations.value = data;
        isLoading.value = false;
      },
      onError: (e) {
        error.value = e.toString();
        isLoading.value = false;
      },
    );
  }

  Future<void> addNewObservation(
      String type, String value, String unit) async {
    try {
      isLoading.value = true;

      final observation = Observation(
        id: '',
        type: type,
        value: value,
        unit: unit,
        issued: DateTime.now(),
      );

      await addObservation(patientId, observation);

      isLoading.value = false;
    } catch (e) {
      error.value = e.toString();
      isLoading.value = false;
    }
  }
}