import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({Key? key}) : super(key: key);

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUsers();
    _searchController.addListener(_filterUsers);
  }

  void _filterUsers() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredUsers = users.where((user) {
        final profile = user['profile'] ?? {};
        final prenom = (profile['prenom'] ?? '').toString().toLowerCase();
        final uId = (profile['U_id'] ?? '').toString().toLowerCase();
        return prenom.contains(query) || uId.contains(query);
      }).toList();
    });
  }

  Future<void> _loadUsers() async {
    try {
      final fetchedUsers = await AuthService.getAllProfiles();
      setState(() {
        users = fetchedUsers;
        filteredUsers = fetchedUsers;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading users: $e')),
        );
      }
    }
  }

  Future<void> _showUserDetailsDialog(Map<String, dynamic> data) async {
    // Direct access to the profile and tracking data
    final profile = data['profile'] ?? {};
    final tracking = data['tracking'] ?? {};

    await showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Détail de l\'utilisateur',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(color: Colors.grey),
              const SizedBox(height: 16),
              const Text('Infos générales',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),
              const SizedBox(height: 16),
              ...[
                {'label': 'Prénom', 'value': profile['prenom']},
                {
                  'label': 'Date de naissance',
                  'value': profile['dateNaissance'] != null
                      ? DateFormat('dd/MM/yyyy')
                          .format(DateTime.parse(profile['dateNaissance']))
                      : '_'
                },
                {'label': 'Email', 'value': profile['email'] ?? '_'},
                {
                  'label': 'Date d\'inscription',
                  'value': profile['dateCreation'] != null
                      ? DateFormat('dd/MM/yyyy')
                          .format(DateTime.parse(profile['dateCreation']))
                      : '_'
                },
                {'label': 'Partenaire', 'value': tracking['partenaire'] ?? '_'},
                {'label': 'Source', 'value': tracking['source'] ?? '_'},
              ]
                  .map((info) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: _infoRow(
                          info['label'] as String,
                          info['value']?.toString() ?? '_',
                        ),
                      ))
                  .toList(),
              const SizedBox(height: 24),
              const Text('dernières transactions',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor:
                        MaterialStateProperty.all(Colors.grey[100]),
                    dataRowColor: MaterialStateProperty.all(Colors.white),
                    columnSpacing: 40,
                    headingRowHeight: 48,
                    dataRowHeight: 56,
                    columns: const [
                      DataColumn(
                        label: Text('DATE',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text('PORTEUR',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text('PRODUIT',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text('STATUT',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      DataColumn(
                        label: Text('MONTANT (€)',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                    rows: const [
                      DataRow(
                        cells: [
                          DataCell(
                              Text('—', style: TextStyle(color: Colors.black))),
                          DataCell(
                              Text('—', style: TextStyle(color: Colors.black))),
                          DataCell(
                              Text('—', style: TextStyle(color: Colors.black))),
                          DataCell(
                              Text('—', style: TextStyle(color: Colors.black))),
                          DataCell(
                              Text('—', style: TextStyle(color: Colors.black))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 150, // Fixed width for labels
          child: Text(
            '$label : ',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  Future<Map<String, dynamic>> _fetchDetailedProfile(String profileId) async {
    try {
      final profileData = await AuthService.getProfilebyProfileId(profileId);
      final trackingData = await AuthService.getTrackingByProfileId(profileId);

      // Return the data without additional nesting
      return {
        'profile': profileData['profile'] ??
            profileData, // Handle both nested and direct response
        'tracking': trackingData
      };
    } catch (e) {
      throw Exception('Failed to fetch profile details: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Étude des utilisateurs',
            style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Rechercher un utilisateur',
                      labelStyle: const TextStyle(color: Colors.black),
                      hintStyle: const TextStyle(
                          color: Color.fromARGB(255, 62, 60, 60)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Colors.grey[100]),
                        dataRowColor: MaterialStateProperty.all(Colors.white),
                        columns: const [
                          DataColumn(
                            label: Text('U-ID',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('PRÉNOM',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('EMAIL',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('DATE DE CRÉATION',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('CA (€)',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('NOMBRE D\'ACHATS',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                          DataColumn(
                            label: Text('DÉTAIL',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                        rows: filteredUsers.map((user) {
                          final profile = user['profile'] ?? {};
                          final creationDate = DateTime.tryParse(
                                  profile['dateCreation'] ?? '') ??
                              DateTime.now();
                          return DataRow(
                            cells: [
                              DataCell(Text(
                                profile['U_id']?.toString() ??
                                    '', // Changed from user['U_id'] to profile['U_id']
                                style: const TextStyle(color: Colors.black),
                              )),
                              DataCell(Text(profile['prenom']?.toString() ?? '',
                                  style: const TextStyle(color: Colors.black))),
                              DataCell(Text(profile['email']?.toString() ?? '',
                                  style: const TextStyle(color: Colors.black))),
                              DataCell(Text(
                                  DateFormat('dd/MM/yyyy HH:mm')
                                      .format(creationDate),
                                  style: const TextStyle(color: Colors.black))),
                              DataCell(Text(
                                  '${profile['ca']?.toString() ?? '0'} €',
                                  style: const TextStyle(color: Colors.black))),
                              DataCell(Text(
                                  profile['nombreAchats']?.toString() ?? '0',
                                  style: const TextStyle(color: Colors.black))),
                              DataCell(
                                TextButton(
                                  child: const Text('Détail',
                                      style: TextStyle(color: Colors.blue)),
                                  onPressed: () async {
                                    try {
                                      final profileId = profile['_id'];
                                      if (profileId != null) {
                                        final detailedProfile =
                                            await _fetchDetailedProfile(
                                                profileId);
                                        if (mounted) {
                                          _showUserDetailsDialog(
                                              detailedProfile); // This now contains both profile and tracking
                                        }
                                      }
                                    } catch (e) {
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  'Error fetching profile details: $e')),
                                        );
                                      }
                                    }
                                  },
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
