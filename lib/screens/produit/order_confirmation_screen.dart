import 'package:avenir_cosmique_front/screens/produit/payment_success_screen.dart';
import 'package:avenir_cosmique_front/services/transaction_service.dart';
import 'package:avenir_cosmique_front/widgets/CreditCard_form.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/screens/produit/personalisation_produit.dart';
import 'package:flutter/services.dart';
import 'package:avenir_cosmique_front/models/PayPal_model/transaction.dart';

class CardNumberInputFormatter extends TextInputFormatter {
  static const int maxLength = 19;
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (int i = 0; i < digitsOnly.length; i++) {
      if (i != 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digitsOnly[i]);
    }
    String formatted = buffer.toString();
    if (formatted.length > maxLength) {
      formatted = formatted.substring(0, maxLength);
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length > 4) text = text.substring(0, 4);
    String formatted = '';
    for (int i = 0; i < text.length; i++) {
      if (i == 2) formatted += '/';
      formatted += text[i];
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class CscInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length > 3) text = text.substring(0, 3);
    // No space between digits
    String formatted = text;
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class OrderConfirmationScreen extends StatelessWidget {
  final Produit product;
  final Expert expert;
  final Map<String, dynamic> formData;
  final List<String> selectedThemes;
  final dynamic Function(Widget?)? showPageCallback;
  final String transactionId;
  final Transaction transaction;

  const OrderConfirmationScreen({
    Key? key,
    required this.product,
    required this.expert,
    required this.formData,
    required this.selectedThemes,
    this.showPageCallback,
    required this.transactionId,
    required this.transaction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'INTERFACE DE CONFIRMATION D\'ACHAT',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: getExpertBackgroundColor(expert),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      children: [
                        Container(
                          height: 280,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  product.photo ?? expert.photo ?? ''),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: getExpertBackgroundColor(expert),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Product type
                              Text(
                                product.type ?? '',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  letterSpacing: 1.0,
                                ),
                              ),

                              const SizedBox(height: 16),

                              // User details
                              _buildUserDetails(),

                              const SizedBox(height: 12),

                              // Selected themes
                              _buildSelectedThemes(),

                              const SizedBox(height: 20),

                              Align(
                                alignment: Alignment.centerRight,
                                child: SizedBox(
                                  width: 150,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      if (showPageCallback != null) {
                                        showPageCallback!(
                                            ProductPersonalizationScreen(
                                          product: product,
                                          showPageCallback: showPageCallback,
                                        ));
                                      } else {
                                        Navigator.pop(context);
                                      }
                                    },
                                    icon: const Icon(Icons.edit,
                                        color: Colors.white),
                                    label: const Text(
                                      'Modifier',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black87,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              _buildPaymentButtons(),

                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserDetails() {
    final prenom = formData['prenom'] ?? '';
    final genre = formData['genre'] ?? 'Homme';
    final dateNaissance = formData['dateNaissance'] ?? '';

    final prefix = genre.toLowerCase() == 'femme' ? 'Mme' : 'M.';

    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.person, color: Colors.grey[600], size: 16),
            const SizedBox(width: 8),
            Text(
              'Pour : ',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            Expanded(
              child: Text(
                '$prefix $prenom${dateNaissance.isNotEmpty ? ' née le $dateNaissance' : ''}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSelectedThemes() {
    if (selectedThemes.isEmpty) return Container();

    final themesText = selectedThemes.map((theme) => '"$theme"').join(', ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.star, color: Colors.grey[600], size: 16),
            const SizedBox(width: 8),
            Text(
              'Thématique : ',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            Expanded(
              child: Text(
                '[$themesText]',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentButtons() {
    return _PaymentButtonsWithCardForm(
      product: product,
      expert: expert,
      formData: formData,
      selectedThemes: selectedThemes,
    );
  }
}

Color getExpertBackgroundColor(Expert expert) {
  if (expert.backgroundColor != null) {
    try {
      return Color(int.parse(expert.backgroundColor!.replaceAll('#', '0xFF')));
    } catch (e) {
      return Colors.white;
    }
  }
  return Colors.white;
}

class _PaymentButtonsWithCardForm extends StatefulWidget {
  final Produit product;
  final Expert expert;
  final Map<String, dynamic> formData;
  final List<String> selectedThemes;

  const _PaymentButtonsWithCardForm({
    required this.product,
    required this.expert,
    required this.formData,
    required this.selectedThemes,
  });

  @override
  State<_PaymentButtonsWithCardForm> createState() =>
      _PaymentButtonsWithCardFormState();
}

class _PaymentButtonsWithCardFormState
    extends State<_PaymentButtonsWithCardForm> {
  bool showCardForm = false;
  bool isLoadingPayPal = false;
  bool isLoadingCard = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: isLoadingPayPal
                ? null
                : () async {
                    setState(() => isLoadingPayPal = true);
                    try {
                      double price = (widget.product.promo == 'OUI' &&
                              widget.product.prixPromo != null &&
                              widget.product.prixPromo! > 0)
                          ? widget.product.prixPromo!.toDouble()
                          : widget.product.prix.toDouble();
                      String value = (price / 100).toString();

                      final order = await TransactionService.prepareCheckout(
                          value, '[des]');
                      if (order.containsKey("href")) {
                        final Uri url = Uri.parse(order["href"]);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url, mode: LaunchMode.externalApplication);
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Could not get PayPal checkout link")),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error: $e")),
                      );
                    } finally {
                      setState(() => isLoadingPayPal = false);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0070BA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
            ),
            child: isLoadingPayPal
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        'https://www.paypalobjects.com/webstatic/icon/pp258.png',
                        height: 24,
                        width: 24,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                          Icons.payment,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'PayPal',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: isLoadingCard
                ? null
                : () {
                    setState(() {
                      showCardForm = !showCardForm;
                    });
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2C3E50), // fixed color code
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
            ),
            child: isLoadingCard
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.credit_card,
                        color: Colors.white,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Debit or Credit Card',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        if (showCardForm) ...[
          const SizedBox(height: 24),
          CreditCardForm(
            product: widget.product,
            expert: widget.expert,
            formData: widget.formData,
            selectedThemes: widget.selectedThemes,
            onClose: () => setState(() => showCardForm = false),
            transaction: (context.findAncestorWidgetOfExactType<
                    OrderConfirmationScreen>() as OrderConfirmationScreen)
                .transaction,
            onPaymentSuccess: () {
              if ((context.findAncestorWidgetOfExactType<OrderConfirmationScreen>() as OrderConfirmationScreen).showPageCallback != null) {
                (context.findAncestorWidgetOfExactType<OrderConfirmationScreen>() as OrderConfirmationScreen)
                    .showPageCallback!(
                  PaymentSuccessScreen(
                    showPageCallback: (context.findAncestorWidgetOfExactType<OrderConfirmationScreen>() as OrderConfirmationScreen).showPageCallback,
                  ),
                );
              }
            },
          ),
        ],
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Powered by ',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            Image.network(
              'https://www.paypalobjects.com/webstatic/icon/pp258.png',
              height: 16,
              width: 16,
              errorBuilder: (context, error, stackTrace) => Text(
                'PayPal',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
