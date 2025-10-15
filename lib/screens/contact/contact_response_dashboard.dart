import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/contact_service.dart';
import '../../services/auth_service.dart';
import '../../models/contact_model/contact_model.dart';
import 'contact_notifications_dashboard.dart';
import 'contact_historique_dashboard.dart';

class ContactResponseDashboard extends StatefulWidget {
  final Contact contact;
  final Function(Widget)? onNavigate;
  
  const ContactResponseDashboard({
    Key? key, 
    required this.contact,
    this.onNavigate,
  }) : super(key: key);

  @override
  State<ContactResponseDashboard> createState() =>
      _ContactResponseDashboardState();
}

class _ContactResponseDashboardState extends State<ContactResponseDashboard> {
  final TextEditingController _responseController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _responseController.dispose();
    super.dispose();
  }

  Future<void> _sendResponse() async {
    if (_responseController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez saisir une réponse'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final token = await AuthService.getToken();
      if (token != null && widget.contact.id != null) {
        final updatedContact = await ContactService.sendResponse(
          contactId: widget.contact.id!,
          reponse: _responseController.text.trim(),
          token: token,
        );

        if (updatedContact != null) {
          setState(() {
            _isLoading = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Réponse envoyée avec succès'),
              backgroundColor: Colors.green,
            ),
          );

          // Navigate back to notifications dashboard
          if (widget.onNavigate != null) {
            widget.onNavigate!(ContactNotificationsDashboard(onNavigate: widget.onNavigate));
          }
        } else {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Erreur lors de l\'envoi de la réponse'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _goBack() {
    if (widget.onNavigate != null) {
      widget.onNavigate!(ContactNotificationsDashboard(onNavigate: widget.onNavigate));
    }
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
                          widget.onNavigate!(ContactNotificationsDashboard(onNavigate: widget.onNavigate));
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(0xFF2C3E50),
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
                    ),
                    SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if (widget.onNavigate != null) {
                          widget.onNavigate!(ContactHistoriqueDashboard(onNavigate: widget.onNavigate));
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            ],
          ),
        ),
        // Content
        Expanded(
          child: Container(
            color: Colors.grey[50],
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                // Top card - Contact info taking full width
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Contact info header
                      _buildInfoRow('Notification : ', widget.contact.cId.toString()),
                      _buildInfoRow('Type : ', widget.contact.telephone != null ? 'Question' : 'Anonymous'),
                      _buildInfoRow('Source : ', 'Anonymous'),
                      _buildInfoRow('Date : ', widget.contact.createdAt != null 
                          ? DateFormat('yyyy-MM-dd HH:mm:ss').format(widget.contact.createdAt!)
                          : 'N/A'),
                      _buildInfoRow('Client : ', widget.contact.nom),
                      _buildInfoRow('Adresse mail client : ', widget.contact.email),
                      if (widget.contact.telephone != null)
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          margin: EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: _buildInfoRow('Téléphone client : ', widget.contact.telephone!),
                        ),
                    ],
                  ),
                ),
                
                SizedBox(height: 24),
                
                // Bottom row - Message + buttons on left, Response on right
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left side - Message and buttons
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Message section
                              Text(
                                'MESSAGE CLIENT :',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                constraints: BoxConstraints(minHeight: 120),
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.grey[300]!),
                                ),
                                child: Text(
                                  widget.contact.message,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              
                              Spacer(),
                              
                              // Action buttons at bottom
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Color(0xFF2C3E50),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: InkWell(
                                      onTap: _goBack,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.arrow_back, color: Colors.white, size: 16),
                                          SizedBox(width: 8),
                                          Text(
                                            'Revenir',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: _isLoading ? Colors.grey : Colors.green,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: InkWell(
                                      onTap: _isLoading ? null : _sendResponse,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          _isLoading
                                              ? SizedBox(
                                                  width: 16,
                                                  height: 16,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                                  ),
                                                )
                                              : Icon(Icons.check, color: Colors.white, size: 16),
                                          SizedBox(width: 8),
                                          Text(
                                            _isLoading ? 'Envoi...' : 'À valider',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 24),
                      // Right side - Response section
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Votre Réponse',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 16),
                              Expanded(
                                child: TextField(
                                  controller: _responseController,
                                  maxLines: null,
                                  expands: true,
                                  textAlignVertical: TextAlignVertical.top,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Tapez votre réponse ici...',
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                      borderSide: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                      borderSide: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                      borderSide: BorderSide(color: Colors.blue),
                                    ),
                                    contentPadding: EdgeInsets.all(16),
                                    filled: true,
                                    fillColor: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
