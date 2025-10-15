import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/widgets/product_personalization_cards.dart';
import 'package:avenir_cosmique_front/services/expert_service.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:avenir_cosmique_front/services/transaction_service.dart';
import 'package:avenir_cosmique_front/screens/produit/order_confirmation_screen.dart';

class ProductPersonalizationScreen extends StatefulWidget {
  final Produit product;
  final Function(Widget?)? showPageCallback;

  const ProductPersonalizationScreen({
    Key? key,
    required this.product,
    this.showPageCallback,
  }) : super(key: key);

  @override
  State<ProductPersonalizationScreen> createState() =>
      _ProductPersonalizationScreenState();
}

class _ProductPersonalizationScreenState
    extends State<ProductPersonalizationScreen> {
  // Add state variables for personalization options
  final _formKey = GlobalKey<FormState>();
  final List<String> selectedThemes = [];
  final int maxThemeSelections = 3;
  Expert? expert;
  bool isLoadingExpert = false;
  Map<String, dynamic>? userData;
  Map<String, dynamic> currentFormData = {};
  List<String> currentSelectedThemes = [];

  @override
  void initState() {
    super.initState();
    _loadExpert();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final data = await AuthService.getUserData();
      if (mounted) {
        setState(() {
          userData = data;
        });
      }
    } catch (e) {
      print('Error loading user data: $e');
      // User might not be logged in, continue without user data
    }
  }

  Future<void> _loadExpert() async {
    setState(() {
      isLoadingExpert = true;
    });

    try {
      // Get expert name from product.voyant list (should contain expert names)
      if (widget.product.voyant.isNotEmpty) {
        final expertName = widget.product.voyant.first; // Get first expert

        // Fetch all experts and find the one matching the name
        final experts = await ExpertService.getExperts();
        final foundExpert = experts.firstWhere(
          (expert) => expert.nom.toLowerCase() == expertName.toLowerCase(),
          orElse: () => Expert(eId: 0, nom: expertName), // Fallback
        );

        setState(() {
          expert = foundExpert;
        });
      } else {
        // Fallback if no expert specified
        setState(() {
          expert = Expert(
              eId: 1,
              nom: 'Expert par défaut',
              mastery: 'Consultation générale');
        });
      }
    } catch (e) {
      print('Error loading expert: $e');
      // Fallback expert in case of error
      setState(() {
        expert = Expert(
            eId: 1,
            nom: widget.product.voyant.isNotEmpty
                ? widget.product.voyant.first
                : 'Expert',
            mastery: 'Consultation spécialisée');
      });
    } finally {
      setState(() {
        isLoadingExpert = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section with title and back button
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Back button row

                      // Title section
                      Text(
                        'PERSONNALISER DE VOTRE COMMANDE',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),

                // Product summary
                isLoadingExpert
                    ? Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey[200],
                        ),
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    : getProductPersonalizationCard(
                        widget.product,
                        expert: expert,
                        userData: userData,
                        onFormDataChanged: (formData) {
                          setState(() {
                            currentFormData = formData;
                          });
                        },
                        onThemesChanged: (themes) {
                          setState(() {
                            currentSelectedThemes = themes;
                          });
                        },
                      ),
                const SizedBox(height: 16),

                // Submit button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _submitOrder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Passez au paiement',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitOrder() async {
    if (_formKey.currentState!.validate()) {
      Map<String, dynamic> formData = currentFormData.isNotEmpty
          ? currentFormData
          : {
              'prenom': userData?['prenom'] ?? '',
              'genre': userData?['genre'] ?? 'Homme',
              'dateNaissance': userData?['dateNaissance'] != null
                  ? _formatDateFromUserData(userData!['dateNaissance'])
                  : '',
              'heureNaissance': userData?['heureNaissance'] != null
                  ? _extractHourFromDateNaissance(userData!['dateNaissance'])
                  : '',
              'lieuNaissance': '',
            };

      List<String> selectedThemes =
          currentSelectedThemes.isNotEmpty ? currentSelectedThemes : [];
      final currentUser = await AuthService.getUserData();
      final userId = currentUser?['sub'];
      final profileResponse = await AuthService.getProfileByUserId(userId);
      final profile = profileResponse['profile'];

      final token = await AuthService.getToken();
      try {
        final transaction = await TransactionService.createPendingTransaction({
          'T_id': DateTime.now().millisecondsSinceEpoch,
          'user_id': profile['U_id'],
          'product_id': widget.product.pId,
          'amount': widget.product.prixPromo ?? widget.product.prix,
          'platform': 'PayPal',
          'name': formData['prenom'] ?? '',
          'gender': formData['genre'] ?? '',
          'dob': convertToIsoDate(formData['dateNaissance'] ?? ''),
          'delivered': 0,
          'critiria': selectedThemes.isNotEmpty ? selectedThemes.join(',') : '',
          'email': 1,
          'status': 'PENDING',
          'tob': formData['heureNaissance'] ?? '',
          'cob': formData['lieuNaissance'] ?? '',
          'lovername': formData['prenomPartenaire'] ?? '',
          'loverdob':
              convertToIsoDate(formData['dateNaissancePartenaire'] ?? ''),
          'lovergender': formData['genrePartenaire'] ?? '',
        }, token!);
        final transactionId = transaction.id;

        // Navigate to confirmation screen, pass transaction
        if (widget.showPageCallback != null) {
          widget.showPageCallback!(
            OrderConfirmationScreen(
              transactionId: transactionId,
              product: widget.product,
              expert: expert!,
              formData: formData,
              selectedThemes: selectedThemes,
              transaction: transaction,
              showPageCallback: widget.showPageCallback,
            ),
          );
        }
      } catch (e) {
        print('Transaction creation error: $e');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Erreur lors de la création de la transaction')),
        );
      }
    }
  }

  String _formatDateFromUserData(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      print('Error formatting date: $e');
      return dateString; // Return original if parsing fails
    }
  }

  String _extractHourFromDateNaissance(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final hour = date.hour.toString().padLeft(2, '0');
      final minute = date.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      return '';
    }
  }

  String convertToIsoDate(String date) {
    // Expects date in "dd/MM/yyyy"
    final parts = date.split('/');
    if (parts.length == 3) {
      return '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';
    }
    return date; // fallback, send as is
  }
}
