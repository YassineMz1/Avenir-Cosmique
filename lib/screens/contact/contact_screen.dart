import 'package:flutter/material.dart';
import '../../services/contact_service.dart';
import '../../services/auth_service.dart';
import '../user/login_screen.dart';

class ContactScreen extends StatefulWidget {
  final Function(Widget?)? showPageCallback;

  const ContactScreen({
    Key? key,
    this.showPageCallback,
  }) : super(key: key);

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();

  bool _isLoading = false;
  bool _isAuthenticated = false;
  Map<String, String> _errors = {};

  @override
  void initState() {
    super.initState();
    _checkAuthentication();
  }

  Future<void> _checkAuthentication() async {
    try {
      final isLoggedIn = await AuthService.checkAuthentication();
      final userData = await AuthService.getUserData();

      setState(() {
        _isAuthenticated = isLoggedIn;
      });

      if (userData != null) {
        _nomController.text = userData['nom'] ?? '';
        _emailController.text = userData['email'] ?? '';
      }
    } catch (e) {
      setState(() {
        _isAuthenticated = false;
      });
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _telephoneController.dispose();
    super.dispose();
  }

  void _clearErrors() {
    setState(() {
      _errors.clear();
    });
  }

  Future<void> _submitForm() async {
    // Check if user is authenticated first
    if (!_isAuthenticated) {
      _showLoginRequiredDialog();
      return;
    }

    _clearErrors();

    // Validate form data
    final errors = ContactService.validateContactData(
      nom: _nomController.text.trim(),
      email: _emailController.text.trim(),
      message: _messageController.text.trim(),
      telephone: _telephoneController.text.trim(),
    );

    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Get user token
      final token = await AuthService.getToken();

      if (token == null) {
        _showLoginRequiredDialog();
        return;
      }

      // Use authenticated endpoint
      final contact = await ContactService.createContact(
        nom: _nomController.text.trim(),
        email: _emailController.text.trim(),
        message: _messageController.text.trim(),
        telephone: _telephoneController.text.trim().isEmpty
            ? null
            : _telephoneController.text.trim(),
        token: token,
      );

      if (contact != null) {
        _showSuccessDialog();
        _clearForm();
      } else {
        _showErrorDialog(
            'Erreur lors de l\'envoi du message. Veuillez réessayer.');
      }
    } catch (e) {
      print('Error submitting contact form: $e');
      _showErrorDialog('Une erreur s\'est produite. Veuillez réessayer.');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showLoginRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: Text(
          'Connexion requise',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Vous devez être connecté pour envoyer un message. Souhaitez-vous vous connecter maintenant ?',
          style: TextStyle(color: Colors.grey[700]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Annuler',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigate to login screen
              widget.showPageCallback?.call(
                  LoginScreen(showPageCallback: widget.showPageCallback));
            },
            child: Text(
              'Se connecter',
              style: TextStyle(color: Color(0xFF2196F3)),
            ),
          ),
        ],
      ),
    );
  }

  void _clearForm() {
    _nomController.clear();
    _emailController.clear();
    _messageController.clear();
    _telephoneController.clear();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: Text(
          'Message envoyé',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Votre message a été envoyé avec succès. Nous vous répondrons dans les plus brefs délais.',
          style: TextStyle(color: Colors.grey[700]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: TextStyle(color: Color(0xFF2196F3)),
            ),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: Text(
          'Erreur',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: TextStyle(color: Colors.grey[700]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: TextStyle(color: Color(0xFF2196F3)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),

              // Title with underline
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CONTACTEZ-NOUS',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    height: 3,
                    width: 60,
                    color: Color(0xFF2196F3),
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Authentication required notice
              if (!_isAuthenticated) ...[
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFE57373), width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Color(0xFFD32F2F),
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Connexion requise',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD32F2F),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Vous devez être connecté pour envoyer un message.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFFD32F2F),
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          widget.showPageCallback?.call(LoginScreen(
                              showPageCallback: widget.showPageCallback));
                        },
                        child: Text(
                          'Se connecter',
                          style: TextStyle(
                            color: Color(0xFFD32F2F),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],

              // Description text
              Text(
                'Merci de prendre le temps de nous contacter. Votre satisfaction est notre priorité, et nous sommes à votre écoute pour répondre à toutes vos questions. Que ce soit pour une demande d\'information, une vérification concernant votre compte ou une réclamation, notre équipe est là pour vous accompagner et vous apporter des réponses adaptées.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),

              SizedBox(height: 30),

              // Name field
              _buildFieldLabel('Votre Nom :'),
              SizedBox(height: 8),
              _buildTextField(
                controller: _nomController,
                hintText: '',
                errorText: _errors['nom'],
              ),

              SizedBox(height: 20),

              // Email field
              _buildFieldLabel(
                  'L\'adresse E-mail pour recevoir votre réponse :'),
              SizedBox(height: 8),
              _buildTextField(
                controller: _emailController,
                hintText: '',
                keyboardType: TextInputType.emailAddress,
                errorText: _errors['email'],
              ),

              SizedBox(height: 20),

              // Message field
              _buildFieldLabel('Votre Message :'),
              SizedBox(height: 8),
              _buildTextField(
                controller: _messageController,
                hintText: '',
                maxLines: 5,
                errorText: _errors['message'],
              ),

              SizedBox(height: 20),

              // Urgent contact notice
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFFFFF3CD),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Color(0xFFFDB94E), width: 1),
                ),
                child: Text(
                  'Si votre demande est urgente ou nécessite une prise de contact directe avec l\'un de nos responsables, nous vous invitons à nous laisser votre numéro de téléphone.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF856404),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Phone field
              _buildFieldLabel('Votre Téléphone :'),
              SizedBox(height: 8),
              _buildTextField(
                controller: _telephoneController,
                hintText: '',
                keyboardType: TextInputType.phone,
                errorText: _errors['telephone'],
              ),

              SizedBox(height: 30),

              // Buttons
              Row(
                children: [
                  _buildButton(
                    text: 'Confirmer',
                    backgroundColor: Color(0xFF2196F3),
                    textColor: Colors.white,
                    icon: Icons.check,
                    onPressed: _isLoading ? null : _submitForm,
                    isLoading: _isLoading,
                  ),
                  SizedBox(width: 16),
                  _buildButton(
                    text: 'Annuler',
                    backgroundColor: Color(0xFF6C757D),
                    textColor: Colors.white,
                    icon: Icons.close,
                    onPressed: _isLoading ? null : _clearForm,
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Note section
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFD1ECF1),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Color(0xFFBEE5EB), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Note :',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0C5460),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '• ',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF0C5460),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Les informations recueillies via ce formulaire seront utilisées uniquement pour le traitement de votre demande. Elles ne seront en aucun cas conservées ni associées à votre profil.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF0C5460),
                              height: 1.4,
                            ),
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
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: errorText != null ? Colors.red : Color(0xFFCED4DA),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            onChanged: (value) {
              if (errorText != null) {
                _clearErrors();
              }
            },
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey[500]),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: maxLines > 1 ? 12 : 8,
              ),
            ),
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
            ),
          ),
        ),
        if (errorText != null) ...[
          SizedBox(height: 4),
          Text(
            errorText,
            style: TextStyle(
              fontSize: 12,
              color: Colors.red,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildButton({
    required String text,
    required Color backgroundColor,
    required Color textColor,
    required IconData icon,
    required VoidCallback? onPressed,
    bool isLoading = false,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: isLoading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(textColor),
              ),
            )
          : Icon(
              icon,
              size: 16,
              color: textColor,
            ),
      label: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        elevation: 0,
      ),
    );
  }
}
