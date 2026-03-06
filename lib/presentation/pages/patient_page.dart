import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patienfirebaseflutter/domain/entities/patients.dart';
import 'package:patienfirebaseflutter/presentation/pages/patient_detail_page.dart';
import '../controllers/patient_controller.dart';

class PatientPage extends StatelessWidget {
  const PatientPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Tableau de Bord", 
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => controller.listenPatients(),
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.patients.isEmpty) {
          return const Center(child: CircularProgressIndicator(color: Colors.indigoAccent));
        }

        if (controller.error.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_off, color: Colors.redAccent, size: 80),
                  const SizedBox(height: 16),
                  Text(controller.error.value, 
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => controller.listenPatients(),
                    icon: const Icon(Icons.refresh),
                    label: const Text("Réessayer"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                  )
                ],
              ),
            ),
          );
        }

        if (controller.patients.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_search_outlined, size: 100, color: Colors.indigo.withOpacity(0.2)),
                const Text("Aucun patient dans la base", 
                  style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500)),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 15, bottom: 100),
          itemCount: controller.patients.length,
          itemBuilder: (_, index) {
            final p = controller.patients[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.indigoAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.person, color: Colors.indigoAccent, size: 28),
                ),
                title: Text(p.name, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF2D3142))),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("📞 ${p.phone}", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.wc, size: 12, color: Colors.indigoAccent.withOpacity(0.5)),
                          const SizedBox(width: 4),
                          Text(p.gender, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                          const SizedBox(width: 10),
                          Icon(Icons.cake, size: 12, color: Colors.indigoAccent.withOpacity(0.5)),
                          const SizedBox(width: 4),
                          Text(p.birthDate, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                trailing: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.chevron_right, color: Colors.indigoAccent),
                ),
                onTap: () => Get.to(() => PatientDetailPage(patient: p)),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPatientBottomSheet(context, controller),
        label: const Text("Nouveau Patient", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        icon: const Icon(Icons.person_add_alt_1, color: Colors.white),
        backgroundColor: Colors.indigoAccent,
        elevation: 4,
      ),
    );
  }

  void _showAddPatientBottomSheet(BuildContext context, PatientController controller) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final birthDateController = TextEditingController();
    String selectedGender = "Homme";

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.only(left: 25, right: 25, top: 25, bottom: 40),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text("Nouveau Patient", 
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF2D3142))),
              const Text("Veuillez remplir les informations ci-dessous", 
                style: TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 30),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Nom Complet",
                  hintText: "Ex: Jean Dupont",
                  prefixIcon: const Icon(Icons.person_outline, color: Colors.indigoAccent),
                  filled: true,
                  fillColor: const Color(0xFFF5F7FB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedGender,
                      decoration: InputDecoration(
                        labelText: "Genre",
                        filled: true,
                        fillColor: const Color(0xFFF5F7FB),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                      ),
                      items: ["Homme", "Femme"].map((String value) => 
                        DropdownMenuItem<String>(value: value, child: Text(value))).toList(),
                      onChanged: (val) => selectedGender = val!,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: birthDateController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Naissance",
                        prefixIcon: const Icon(Icons.calendar_today, size: 18),
                        filled: true,
                        fillColor: const Color(0xFFF5F7FB),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                      ),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                        if (pickedDate != null) {
                          birthDateController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Téléphone",
                  hintText: "Ex: +221 77 000 00 00",
                  prefixIcon: const Icon(Icons.phone_outlined, color: Colors.indigoAccent),
                  filled: true,
                  fillColor: const Color(0xFFF5F7FB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    if (nameController.text.isNotEmpty) {
                      final newPatient = Patient(
                        id: DateTime.now().millisecondsSinceEpoch.toString(), 
                        name: nameController.text, 
                        phone: phoneController.text,
                        gender: selectedGender,
                        birthDate: birthDateController.text,
                      );
                      controller.addNewPatient(newPatient);
                      Get.back();
                      Get.snackbar(
                        "Succès", 
                        "Le patient a été ajouté à la file d'attente",
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        borderRadius: 15,
                        margin: const EdgeInsets.all(15),
                        icon: const Icon(Icons.check_circle, color: Colors.white),
                      );
                    }
                  },
                  child: const Text("CRÉER LE DOSSIER", 
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
