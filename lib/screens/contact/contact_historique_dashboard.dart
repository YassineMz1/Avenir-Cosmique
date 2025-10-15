import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/contact_model/contact_model.dart';
import 'contact_notifications_dashboard.dart';
import 'contact_response_dashboard.dart';

class ContactHistoriqueDashboard extends StatefulWidget {
  final Function(Widget)? onNavigate;

  const ContactHistoriqueDashboard({Key? key, this.onNavigate})
      : super(key: key);

  static void addToHistorique(Contact contact) {
    _ContactHistoriqueDashboardState._historiqueContacts.add(contact);
  }

  @override
  State<ContactHistoriqueDashboard> createState() =>
      _ContactHistoriqueDashboardState();
}

class _ContactHistoriqueDashboardState
    extends State<ContactHistoriqueDashboard> {
  static List<Contact> _historiqueContacts = [];
  List<Contact> _filteredContacts = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredContacts = _historiqueContacts;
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
      _filteredContacts = _historiqueContacts.where((contact) {
        final nom = contact.nom.toLowerCase();
        final email = contact.email.toLowerCase();
        final cId = contact.cId.toString().toLowerCase();
        return nom.contains(query) ||
            email.contains(query) ||
            cId.contains(query);
      }).toList();
    });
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
                    GestureDetector(
                      onTap: () {
                        if (widget.onNavigate != null) {
                          widget.onNavigate!(ContactNotificationsDashboard(
                              onNavigate: widget.onNavigate));
                        }
                      },
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'En attente',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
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
                  'HISTORIQUE',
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
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(Colors.grey[100]),
                dataRowColor: MaterialStateProperty.all(Colors.white),
                columns: const [
                  DataColumn(
                    label: Text('ID',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('TYPE',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('CREATED_AT',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('CLIENT',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('REPLYTO',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('MESSAGE',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('VU',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('REP',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('REÇU',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('READ',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  DataColumn(
                    label: Text('CHECK',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
                rows: _filteredContacts.map((contact) {
                  final creationDate = contact.createdAt != null
                      ? DateFormat('yyyy-MM-dd HH:mm:ss')
                          .format(contact.createdAt!)
                      : '—';

                  return DataRow(
                    cells: [
                      DataCell(Text(
                        contact.cId.toString(),
                        style: const TextStyle(color: Colors.black),
                      )),
                      DataCell(Text(
                        contact.telephone != null ? 'Question' : 'Anonymous',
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
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(
                            Icons.check,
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
                            contact.reponse != null ? Icons.check : Icons.close,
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
                        GestureDetector(
                          onTap: () {
                            if (widget.onNavigate != null) {
                              widget.onNavigate!(ContactResponseDashboard(
                                contact: contact,
                                onNavigate: widget.onNavigate,
                              ));
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.chrome_reader_mode_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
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
