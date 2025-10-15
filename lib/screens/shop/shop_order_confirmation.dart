import 'package:avenir_cosmique_front/widgets/CreditCard_form.dart';
import 'package:avenir_cosmique_front/services/transaction_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:avenir_cosmique_front/screens/produit/payment_success_screen.dart';
import 'package:flutter/material.dart';

class ShopOrderConfirmation extends StatelessWidget {
  final Map<String, dynamic> pack;
  final VoidCallback? onPayPal;
  final VoidCallback? onCard;
  final Function(Widget?)? showPageCallback;

  const ShopOrderConfirmation({
    Key? key,
    required this.pack,
    this.onPayPal,
    this.onCard,
    this.showPageCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        (pack['color'] != Colors.white && pack['color'] != Colors.grey[300]);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              "INTERFACE DE CONFIRMATION D'ACHAT",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: SingleChildScrollView(
                  child: Container(
                    width: 550,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: pack['color'],
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 24,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: pack['iconBackground'],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                pack['icon'],
                                color: pack['iconColor'],
                                size: 22,
                              ),
                            ),
                            Spacer(),
                            Text(
                              '1 credit = 1 message au Tchat',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        Text(
                          pack['title'],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        Text(
                          '${pack['credits']}',
                          style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                            height: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Text(
                            'Credits',
                            style: TextStyle(
                              fontSize: 18,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '${pack['price'].toStringAsFixed(2)}€',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                        SizedBox(height: 18),
                        Divider(
                          color: isDark ? Colors.white24 : Colors.black26,
                          thickness: 1,
                          height: 1,
                        ),
                        SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding:
                              EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                          child: Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    // Show loading dialog
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => Center(child: CircularProgressIndicator()),
                                    );
                                    try {
                                      final checkout = await TransactionService.prepareCheckout(
                                        pack['price'].toString(),
                                        pack['title'] ?? 'Achat de crédits',
                                      );
                                      Navigator.of(context).pop(); // Remove loading
                                      final url = checkout['url'];
                                      if (await canLaunch(url)) {
                                        await launch(url);
                                        // Optionally, after payment, navigate to success screen
                                        if (showPageCallback != null) {
                                          showPageCallback!(PaymentSuccessScreen(showPageCallback: showPageCallback));
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Impossible d\'ouvrir PayPal.')),
                                        );
                                      }
                                    } catch (e) {
                                      Navigator.of(context).pop();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Erreur PayPal: $e')),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFFFCC43),
                                    foregroundColor: Colors.black,
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    'PayPal',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      color: Colors.blue[900],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => CreditCardForm(
                                        amount: pack['price'],
                                        onClose: () => Navigator.of(context).pop(),
                                        showPageCallback: showPageCallback,
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.credit_card, color: Colors.white),
                                  label: Text(
                                    'Debit or Credit Card',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black87,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Powered by PayPal',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.blue[900],
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
