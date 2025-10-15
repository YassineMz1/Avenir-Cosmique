import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/contact_service.dart';
import '../../services/auth_service.dart';
import '../../models/contact_model/contact_model.dart';
import 'contact_historique_dashboard.dart';
import 'contact_response_dashboard.dart';

class ContactNotificationsDashboard extends StatefulWidget {
  final Function(Widget)? onNavigate;

  const ContactNotificationsDashboard({Key? key, this.onNavigate})
      : super(key: key);

  @override
  State<ContactNotificationsDashboard> createState() =>
      _ContactNotificationsDashboardState();
}

class _ContactNotificationsDashboardState
    extends State<ContactNotificationsDashboard> {
  List<Contact> _contacts = [];
  List<Contact> _filteredContacts = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();
  Set<String> _checkedContacts = {}; // Track which contacts have been checked

  @override
  void initState() {
    super.initState();
    _loadContacts();
    _searchController.addListener(_filterContacts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterContacts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredContacts = _contacts.where((contact) {
        final nom = contact.nom.toLowerCase();
        final email = contact.email.toLowerCase();
        final cId = contact.cId.toString().toLowerCase();
        return nom.contains(query) ||
            email.contains(query) ||
            cId.contains(query);
      }).toList();
    });
  }

  Future<void> _loadContacts() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final token = await AuthService.getToken();
      if (token != null) {
        final contacts = await ContactService.getAllContacts(token: token);
        setState(() {
          _contacts = contacts;
          _filteredContacts = contacts;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Token d\'authentification manquant')),
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors du chargement des contacts: $e')),
        );
      }
    }
  }

  Future<void> _checkContact(Contact contact) async {
    // Send to historique and mark as checked
    setState(() {
      _checkedContacts.add(contact.id ?? contact.cId.toString());
    });

    // Add to historique
    ContactHistoriqueDashboard.addToHistorique(contact);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header with tabs
        Container(
          width: double.infinity,
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Navigation tabs
              Container(
                padding: EdgeInsets.only(left: 16, top: 16),
                child: Row(
                  children: [
                    Text(
                      'Notification Admin',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'En attente',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if (widget.onNavigate != null) {
                          widget.onNavigate!(ContactHistoriqueDashboard(
                              onNavigate: widget.onNavigate));
                        }
                      },
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(0xFF2C3E50),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Historique',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Dark header bar
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                margin: EdgeInsets.only(top: 16),
                color: Color(0xFF2C3E50),
                child: Text(
                  'EN ATTENTE DE RÉPONSE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Show entries and Copy button
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      'Afficher',
                      style: TextStyle(color: Colors.black),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: 10,
                          items: [10, 25, 50, 100].map((int value) {
                            return DropdownMenuItem<int>(
                              value: value,
                              child: Text(value.toString()),
                            );
                          }).toList(),
                          onChanged: (int? value) {},
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'éléments',
                      style: TextStyle(color: Colors.black),
                    ),
                    Spacer(),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Copy',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    Spacer(),
                    Container(
                      width: 200,
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          hintText: 'Rechercher :',
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Data table
        _isLoading
            ? Expanded(child: Center(child: CircularProgressIndicator()))
            : Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    child: DataTable(
                      headingRowColor:
                          MaterialStateProperty.all(Colors.grey[100]),
                      dataRowColor: MaterialStateProperty.all(Colors.white),
                      columns: const [
                        DataColumn(
                          label: Text('ID',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('TYPE',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('CREATED_AT',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('CLIENT',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('REPLYTO',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('MESSAGE',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('VU',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('REP',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('REÇU',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('READ',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                        DataColumn(
                          label: Text('CHECK',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                      rows: _filteredContacts.map((contact) {
                        final creationDate = contact.createdAt != null
                            ? DateFormat('yyyy-MM-dd HH:mm:ss')
                                .format(contact.createdAt!)
                            : '—';

                        final contactId = contact.id ?? contact.cId.toString();
                        final isChecked = _checkedContacts.contains(contactId);

                        return DataRow(
                          cells: [
                            DataCell(Text(
                              contact.cId.toString(),
                              style: const TextStyle(color: Colors.black),
                            )),
                            DataCell(Text(
                              contact.telephone != null
                                  ? 'Question'
                                  : 'Anonymous',
                              style: const TextStyle(color: Colors.black),
                            )),
                            DataCell(Text(
                              creationDate,
                              style: const TextStyle(color: Colors.black),
                            )),
                            DataCell(Text(
                              contact.nom,
                              style: const TextStyle(color: Colors.black),
                            )),
                            DataCell(Text(
                              contact.email,
                              style: const TextStyle(color: Colors.black),
                            )),
                            DataCell(
                              SizedBox(
                                width: 200,
                                child: Text(
                                  contact.message.length > 50
                                      ? '${contact.message.substring(0, 50)}...'
                                      : contact.message,
                                  style: const TextStyle(color: Colors.black),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: contact.reponse != null
                                      ? Colors.green
                                      : Colors.red,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  contact.reponse != null
                                      ? Icons.check
                                      : Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    if (widget.onNavigate != null) {
                                      widget
                                          .onNavigate!(ContactResponseDashboard(
                                        contact: contact,
                                        onNavigate: widget.onNavigate,
                                      ));
                                    }
                                  },
                                  child: Icon(Icons.chrome_reader_mode_rounded,
                                      color: Colors.white, size: 16),
                                ),
                              ),
                            ),
                            DataCell(
                              InkWell(
                                onTap: () => _checkContact(contact),
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color:
                                        isChecked ? Colors.red : Colors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Icon(
                                    isChecked ? Icons.remove : Icons.check,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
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
    );
  }
}
