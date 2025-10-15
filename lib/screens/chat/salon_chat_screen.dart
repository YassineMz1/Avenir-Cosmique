import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/expert_model/expert.dart';
import '../../services/expert_service.dart';

class SalonChatScreen extends StatefulWidget {
  final Function(Widget)? showPageCallback;

  const SalonChatScreen({Key? key, this.showPageCallback}) : super(key: key);

  @override
  State<SalonChatScreen> createState() => _SalonChatScreenState();
}

class _SalonChatScreenState extends State<SalonChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final int _maxCharacters = 250;
  Expert? _selectedExpert;
  List<Expert> _experts = [];
  List<ChatMessage> _chatHistory = [];
  bool _showHistorique = false;

  @override
  void initState() {
    super.initState();
    _loadExperts();
    _loadChatHistory();
    _messageController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _loadExperts() async {
    try {
      final experts = await ExpertService.getExperts();
      setState(() {
        _experts = experts;
        if (_experts.isNotEmpty) {
          _selectedExpert = _experts.first;
        }
      });
    } catch (e) {
      print('Erreur lors du chargement des experts: $e');
    }
  }

  void _loadChatHistory() {
    // Mock chat history data - replace with actual data loading
    _chatHistory = [
      ChatMessage(
        expertName: 'Nikita',
        message: 'Ressens-tu un désir...',
        timestamp: DateTime.now().subtract(Duration(days: 1, hours: 9, minutes: 12)),
        isCompleted: true,
      ),
      ChatMessage(
        expertName: 'Elsa',
        message: 'N\'oublie pas de suivre...',
        timestamp: DateTime.now().subtract(Duration(days: 1, hours: 12)),
        isCompleted: true,
      ),
      ChatMessage(
        expertName: 'Shakira',
        message: 'Prépare-toi à découvrir...',
        timestamp: DateTime.now().subtract(Duration(days: 1, hours: 14, minutes: 35)),
        isCompleted: true,
      ),
    ];
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty && _selectedExpert != null) {
      final newMessage = ChatMessage(
        expertName: _selectedExpert!.nom,
        message: _messageController.text.trim(),
        timestamp: DateTime.now(),
        isCompleted: false,
      );
      
      setState(() {
        _chatHistory.insert(0, newMessage);
        _messageController.clear();
      });

      // Here you would typically send the message to your backend
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Message envoyé à ${_selectedExpert!.nom}'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: _showHistorique ? _buildHistoriqueView() : _buildChatView(),
    );
  }

  Widget _buildChatView() {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusScope.of(context).unfocus(),
      child: SafeArea(
        child: Column(
          children: [
            // Available experts section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Médiums disponibles',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _showHistorique = !_showHistorique;
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xFF2C3E50),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          'Historique',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Container(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _experts.length,
                      itemBuilder: (context, index) {
                        final expert = _experts[index];
                        final isSelected = _selectedExpert?.id == expert.id;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedExpert = expert;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 16),
                            child: Column(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected ? Color(0xFF2C3E50) : Colors.transparent,
                                      width: 3,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      CircleAvatar(
                                        radius: 22,
                                        backgroundImage: expert.photo != null 
                                            ? AssetImage(expert.photo!)
                                            : null,
                                        backgroundColor: Colors.grey[300],
                                        child: expert.photo == null 
                                            ? Icon(Icons.person, color: Colors.grey[600])
                                            : null,
                                      ),
                                      Positioned(
                                        bottom: -1,
                                        right: -1,
                                        child: Container(
                                          width: 12,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  expert.nom,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    color: isSelected ? Color(0xFF2C3E50) : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            // Input area fixed at the bottom
            if (_selectedExpert != null)
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 120,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: TextField(
                        controller: _messageController,
                        maxLines: null,
                        maxLength: _maxCharacters,
                        style: TextStyle(fontSize: 14, color: Colors.black),
                        decoration: InputDecoration(
                          hintText: 'Posez votre première question à ${_selectedExpert!.nom}...',
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          border: InputBorder.none,
                          counterText: '',
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            '${_maxCharacters - _messageController.text.length} caractères restants',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: _messageController.text.trim().isNotEmpty ? _sendMessage : null,
                          icon: Icon(Icons.send, size: 16),
                          label: Text('Envoyer'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoriqueView() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Historique',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showHistorique = false;
                    });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF2C3E50),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    'Retour au Chat',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _chatHistory.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Vous n\'avez pas d\'historique pour l\'instant',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: _chatHistory.length,
                    itemBuilder: (context, index) {
                      final chat = _chatHistory[index];
                      return _buildHistoriqueItem(chat);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoriqueItem(ChatMessage chat) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey[300],
            child: Text(
              chat.expertName.substring(0, 1).toUpperCase(),
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      chat.expertName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      _formatTime(chat.timestamp),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        chat.message,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      DateFormat('dd/MM/yyyy').format(chat.timestamp),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}j';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h${difference.inMinutes % 60}';
    } else {
      return '${difference.inMinutes}min';
    }
  }
}

class ChatMessage {
  final String expertName;
  final String message;
  final DateTime timestamp;
  final bool isCompleted;

  ChatMessage({
    required this.expertName,
    required this.message,
    required this.timestamp,
    required this.isCompleted,
  });
}
