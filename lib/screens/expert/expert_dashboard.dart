import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:flutter/material.dart';
import '../../services/expert_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExpertDashboard extends StatefulWidget {
  const ExpertDashboard({Key? key}) : super(key: key);

  @override
  State<ExpertDashboard> createState() => _ExpertDashboardState();
}

class _ExpertDashboardState extends State<ExpertDashboard> {
  List<Expert> experts = [];
  List<Expert> filteredExperts = [];
  bool _isLoading = true;
  String? _token;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadTokenAndExperts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadTokenAndExperts() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    setState(() => _token = token);
    await _fetchExperts();
  }

  Future<void> _fetchExperts() async {
    setState(() => _isLoading = true);
    try {
      final fetchedExperts = await ExpertService.getExperts();
      setState(() {
        experts = fetchedExperts;
        filteredExperts = fetchedExperts;
      });
    } catch (e) {
      _showError('Erreur: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showExpertDialog({Expert? expert}) async {
    final formKey = GlobalKey<FormState>();
    final nomController = TextEditingController(text: expert?.nom ?? '');
    final photoController = TextEditingController(text: expert?.photo ?? '');
    final descriptionController =
        TextEditingController(text: expert?.description ?? '');
    final bioController = TextEditingController(text: expert?.bio ?? '');
    final masteryController =
        TextEditingController(text: expert?.mastery ?? '');
    // Add new controllers
    final backgroundColorController = TextEditingController(text: expert?.backgroundColor ?? '');
    final rtcController = TextEditingController(text: expert?.rtc ?? '');
    
    final isEdit = expert != null;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEdit ? 'Modifier l\'expert' : 'Ajouter un expert',
          style: const TextStyle(color: Colors.black),
        ),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Nom',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  validator: (v) => v?.isEmpty ?? true ? 'Champ requis' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: photoController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Photo (URL)',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: descriptionController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: bioController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Bio',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: masteryController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Domaine de maîtrise',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: backgroundColorController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Background Color',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: rtcController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'RTC',
                    labelStyle: TextStyle(color: Colors.black),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler', style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate() && _token != null) {
                final newExpert = Expert(
                  id: expert?.id,
                  eId: expert?.eId ?? 0,
                  nom: nomController.text,
                  photo: photoController.text,
                  description: descriptionController.text,
                  bio: bioController.text,
                  mastery: masteryController.text,
                  backgroundColor: backgroundColorController.text, // Add new field
                  rtc: rtcController.text, // Add new field
                );
                try {
                  if (isEdit) {
                    await ExpertService.updateExpert(newExpert);
                  } else {
                    await ExpertService.createExpert(newExpert);
                  }
                  if (mounted) {
                    Navigator.pop(context);
                    await _fetchExperts();
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erreur: $e')),
                    );
                  }
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              isEdit ? 'Enregistrer' : 'Ajouter',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteExpert(Expert expert) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text(
          'Confirmer la suppression',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Êtes-vous sûr de vouloir supprimer l\'expert "${expert.nom}" ?',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Annuler',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Supprimer',
              style: TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _isLoading = true);
      try {
        await ExpertService.deleteExpert(expert.id!);
        setState(() {
          experts.removeWhere((e) => e.id == expert.id);
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Expert supprimé avec succès'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur lors de la suppression: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('Liste des Experts de la plateforme',
            style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _showExpertDialog(),
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value.toLowerCase().trim();
                        filteredExperts = experts.where((expert) {
                          return expert.nom.toLowerCase().contains(_searchQuery);
                        }).toList();
                      });
                    },
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Rechercher un expert',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Colors.grey[100]),
                        dataRowColor: MaterialStateProperty.resolveWith<Color?>(
                          (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.grey[300];
                            }
                            return null;
                          },
                        ),
                        columns: const [
                          DataColumn(
                            label: Text(
                              'ID',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataColumn(
                              label: Text(
                            'NAME',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'STATUS',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'PHOTO',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'DESCRIPTION',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'BIO',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                              label: Text(
                            'MASTERY',
                            style: TextStyle(color: Colors.black),
                          )),
                          DataColumn(
                            label: Text(
                              'BACKGROUND COLOR',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'RTC',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          DataColumn(
                              label: Text(
                            'ACTIONS',
                            style: TextStyle(color: Colors.black),
                          )),
                        ],
                        rows: filteredExperts
                            .where((c) =>
                                c.nom.toLowerCase().contains(_searchQuery))
                            .map(
                              (expert) => DataRow(
                                cells: [
                                  DataCell(Text(
                                    '${expert.eId}',
                                    style: const TextStyle(color: Colors.black),
                                  )),
                                  DataCell(Text(
                                    expert.nom,
                                    style: const TextStyle(color: Colors.black),
                                  )),
                                  DataCell(_buildTableIconCell(expert.nom)),
                                  DataCell(_buildTableIconCell(expert.photo)),
                                  DataCell(
                                      _buildTableIconCell(expert.description)),
                                  DataCell(_buildTableIconCell(expert.bio)),
                                  DataCell(
                                      _buildTableIconCell(expert.mastery?.toString())), // Convert to string if it's not already
                                  DataCell(_buildTableIconCell(expert.backgroundColor)),
                                  DataCell(_buildTableIconCell(expert.rtc)),
                                  DataCell(Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit,
                                            color: Colors.blue),
                                        onPressed: () =>
                                            _showExpertDialog(expert: expert),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete,
                                            color: Colors.red),
                                        onPressed: () => _deleteExpert(expert),
                                      ),
                                    ],
                                  )),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTableIconCell(String? value, {double width = 60}) {
    // Strict empty check that considers null, whitespace, and "null" string
    bool hasValue = value != null &&
        value.trim().isNotEmpty &&
        value.trim().toLowerCase() != "null";

    return Container(
      width: width,
      alignment: Alignment.center,
      child: Icon(
        hasValue ? Icons.check_box : Icons.remove, // Changed to square checkbox
        color: hasValue ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E),
        size: hasValue ? 24 : 20,
      ),
    );
  }
}
