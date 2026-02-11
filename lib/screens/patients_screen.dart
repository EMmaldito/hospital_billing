import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/patient.dart';

class PatientsScreen extends StatefulWidget {
  const PatientsScreen({super.key});

  @override
  State<PatientsScreen> createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Patient> _patients = [];

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    final patients = await _dbHelper.getPatients();
    setState(() {
      _patients = patients;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _patients.isEmpty
          ? const Center(child: Text('No patients found. Add one!'))
          : ListView.builder(
              itemCount: _patients.length,
              itemBuilder: (context, index) {
                final patient = _patients[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(patient.name[0].toUpperCase()),
                    ),
                    title: Text(patient.name),
                    subtitle: Text(
                      'Age: ${patient.age?.toString() ?? 'N/A'} | Gender: ${patient.gender ?? 'N/A'}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showPatientForm(patient: patient),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deletePatient(patient.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPatientForm(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showPatientForm({Patient? patient}) {
    final nameController = TextEditingController(text: patient?.name ?? '');
    final ageController = TextEditingController(text: patient?.age?.toString() ?? '');
    final genderController = TextEditingController(text: patient?.gender ?? '');
    final contactController = TextEditingController(text: patient?.contactNumber ?? '');
    final addressController = TextEditingController(text: patient?.address ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(patient == null ? 'Add Patient' : 'Edit Patient'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name *'),
              ),
              TextField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: genderController,
                decoration: const InputDecoration(labelText: 'Gender'),
              ),
              TextField(
                controller: contactController,
                decoration: const InputDecoration(labelText: 'Contact Number'),
              ),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(labelText: 'Address'),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Name is required')),
                );
                return;
              }

              final newPatient = Patient(
                id: patient?.id,
                name: nameController.text.trim(),
                age: ageController.text.trim().isEmpty ? null : int.tryParse(ageController.text.trim()),
                gender: genderController.text.trim().isEmpty ? null : genderController.text.trim(),
                contactNumber: contactController.text.trim().isEmpty ? null : contactController.text.trim(),
                address: addressController.text.trim().isEmpty ? null : addressController.text.trim(),
              );

              if (patient == null) {
                _dbHelper.insertPatient(newPatient).then((_) {
                  _loadPatients();
                  Navigator.pop(context);
                });
              } else {
                _dbHelper.updatePatient(newPatient).then((_) {
                  _loadPatients();
                  Navigator.pop(context);
                });
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deletePatient(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Patient'),
        content: const Text('Are you sure you want to delete this patient?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _dbHelper.deletePatient(id).then((_) {
                _loadPatients();
                Navigator.pop(context);
              });
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
