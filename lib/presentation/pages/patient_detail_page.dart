import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/patients.dart';
import '../../domain/usecases/add_observation.dart';
import '../../domain/usecases/get_observation.dart';
import '../controllers/patient_detail_controller.dart';

class PatientDetailPage extends StatelessWidget {
  final Patient patient;

  const PatientDetailPage({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      PatientDetailController(
        patientId: patient.id,
        addObservation: AddObservation(Get.find()),
        getObservations: GetObservations(Get.find()),
      ),
      tag: patient.id, // Important pour avoir une instance par patient
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(patient.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
            Text("ID: ${patient.id.length > 8 ? patient.id.substring(0, 8) : patient.id}...", style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.observations.isEmpty) {
          return const Center(child: CircularProgressIndicator(color: Colors.indigoAccent));
        }

        return CustomScrollView(
          slivers: [
            // Header Section
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.indigoAccent,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard("Observations", controller.observations.length.toString(), Icons.analytics),
                    _buildStatCard("Dernière", controller.observations.isEmpty ? "--" : 
                      DateFormat('dd/MM').format(controller.observations.first.issued), Icons.calendar_today),
                  ],
                ),
              ),
            ),

            // Error Message if any
            if (controller.error.isNotEmpty)
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(15)),
                  child: Text(controller.error.value, style: const TextStyle(color: Colors.red)),
                ),
              ),

            // List Title
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 25, 20, 10),
                child: Text("Historique Médical", 
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF2D3142))),
              ),
            ),

            // Observations List
            if (controller.observations.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history_edu, size: 80, color: Colors.indigo.withOpacity(0.1)),
                      const SizedBox(height: 10),
                      const Text("Aucune observation enregistrée", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              )
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final obs = controller.observations[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _getTypeColor(obs.type).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_getTypeIcon(obs.type), color: _getTypeColor(obs.type)),
                        ),
                        title: Text(obs.type.capitalizeFirst!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(DateFormat('dd MMM yyyy - HH:mm').format(obs.issued)),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(obs.value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.indigoAccent)),
                            Text(obs.unit, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: controller.observations.length,
                ),
              ),
            
            const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddObservationSheet(context, controller),
        label: const Text("Nouvelle Mesure", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        icon: const Icon(Icons.add_chart, color: Colors.white),
        backgroundColor: Colors.indigoAccent,
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    String t = type.toLowerCase();
    if (t.contains("tension") || t.contains("pressure")) return Colors.redAccent;
    if (t.contains("poids") || t.contains("weight")) return Colors.orangeAccent;
    if (t.contains("temp") || t.contains("temperature")) return Colors.blueAccent;
    if (t.contains("glycé") || t.contains("glucose")) return Colors.purpleAccent;
    return Colors.greenAccent;
  }

  IconData _getTypeIcon(String type) {
    String t = type.toLowerCase();
    if (t.contains("tension") || t.contains("pressure")) return Icons.favorite;
    if (t.contains("poids") || t.contains("weight")) return Icons.monitor_weight;
    if (t.contains("temp") || t.contains("temperature")) return Icons.thermostat;
    if (t.contains("glycé") || t.contains("glucose")) return Icons.water_drop;
    return Icons.medication;
  }

  void _showAddObservationSheet(BuildContext context, PatientDetailController controller) {
    final valueController = TextEditingController();
    final unitController = TextEditingController();
    String selectedType = "Tension";

    // Unités par défaut selon le type
    Map<String, String> defaultUnits = {
      "Tension": "mmHg",
      "Poids": "kg",
      "Température": "°C",
      "Glycémie": "g/L"
    };
    
    unitController.text = defaultUnits[selectedType]!;

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: StatefulBuilder( // Utilisation de StatefulBuilder pour mettre à jour l'unité dans la BottomSheet
          builder: (context, setState) {
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text("Nouvelle Observation", 
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF2D3142))),
                  const SizedBox(height: 25),
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: InputDecoration(
                      labelText: "Type de mesure",
                      filled: true,
                      fillColor: const Color(0xFFF5F7FB),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                    items: defaultUnits.keys.map((String value) {
                      return DropdownMenuItem<String>(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedType = val!;
                        unitController.text = defaultUnits[selectedType]!;
                      });
                    },
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: valueController,
                          keyboardType: TextInputType.text, // Changé en text pour accepter 120/80
                          decoration: InputDecoration(
                            labelText: "Valeur",
                            hintText: "Ex: 120/80",
                            filled: true,
                            fillColor: const Color(0xFFF5F7FB),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: unitController,
                          decoration: InputDecoration(
                            labelText: "Unité",
                            filled: true,
                            fillColor: const Color(0xFFF5F7FB),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigoAccent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        if (valueController.text.isNotEmpty) {
                          controller.addNewObservation(selectedType, valueController.text, unitController.text);
                          Get.back();
                          Get.snackbar("Mesure ajoutée", "La donnée a été enregistrée avec succès",
                            snackPosition: SnackPosition.TOP,
                            backgroundColor: Colors.indigoAccent,
                            colorText: Colors.white,
                            borderRadius: 15,
                            margin: const EdgeInsets.all(15),
                            icon: const Icon(Icons.check_circle, color: Colors.white),
                          );
                        }
                      },
                      child: const Text("VALIDER LA MESURE", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            );
          }
        ),
      ),
      isScrollControlled: true,
    );
  }
}
