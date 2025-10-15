import 'package:avenir_cosmique_front/models/PayPal_model/transaction.dart';
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:avenir_cosmique_front/screens/produit/order_confirmation_screen.dart';
import 'package:avenir_cosmique_front/services/transaction_service.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

class CreditCardForm extends StatefulWidget {
  final Produit? product;
  final Expert? expert;
  final Map<String, dynamic>? formData;
  final List<String>? selectedThemes;
  final VoidCallback onClose;
  final Transaction? transaction;
  final double? amount;
  final Function(Widget?)? showPageCallback;
  final VoidCallback? onPaymentSuccess;

  CreditCardForm({
    Key? key,
    this.product,
    this.expert,
    this.formData,
    this.selectedThemes,
    required this.onClose,
    this.transaction,
    this.amount,
    this.showPageCallback,
    this.onPaymentSuccess,
  });

  @override
  State<CreditCardForm> createState() => _CreditCardFormState();
}

class _CreditCardFormState extends State<CreditCardForm> {
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();
  Country? selectedCountry = Country.parse('US');
  String mobilePrefix = '+1 ';
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiresController = TextEditingController();
  final TextEditingController cscController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController zipController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  bool showErrors = false;

  void _selectCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          selectedCountry = country;
          mobilePrefix = '+${country.phoneCode} ';
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> stackChildren = [
      Form(
        key: _formKey,
        autovalidateMode:
            showErrors ? AutovalidateMode.always : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.credit_card, color: Colors.black87),
                SizedBox(width: 8),
                Text(
                  'Debit or Credit Card',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.close, color: Colors.black87),
                  onPressed: widget.onClose,
                ),
              ],
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: cardNumberController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Card number',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.credit_card, color: Colors.black),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorStyle: TextStyle(color: Colors.red),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [CardNumberInputFormatter()],
              maxLength: CardNumberInputFormatter.maxLength,
              buildCounter: (context,
                      {required currentLength,
                      required isFocused,
                      required maxLength}) =>
                  SizedBox.shrink(),
              validator: (value) {
                if (value == null || value.isEmpty) return '';
                final digits = value.replaceAll(' ', '');
                if (digits.length < 12 || digits.length > 16) return '';
                if (!RegExp(r'^\d{12,16}').hasMatch(digits)) return '';
                return null;
              },
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: expiresController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Expires',
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    keyboardType: TextInputType.datetime,
                    inputFormatters: [ExpiryDateInputFormatter()],
                    maxLength: 5,
                    buildCounter: (context,
                            {required currentLength,
                            required isFocused,
                            required maxLength}) =>
                        SizedBox.shrink(),
                    validator: (value) {
                      if (value == null || value.isEmpty) return '';
                      if (!RegExp(r'^(0[1-9]|1[0-2])/\d{2}$').hasMatch(value))
                        return '';
                      // Validate month and year
                      final parts = value.split('/');
                      if (parts.length != 2) return '';
                      final month = int.tryParse(parts[0]);
                      final year = int.tryParse(parts[1]);
                      if (month == null || year == null) return '';
                      if (month < 1 || month > 12) return '';
                      // Only allow current year or greater (2-digit)
                      final now = DateTime.now();
                      final currentYear2d =
                          int.parse(now.year.toString().substring(2));
                      if (year < currentYear2d) return '';
                      if (year == currentYear2d && month < now.month) return '';
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: cscController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'CSC',
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    inputFormatters: [CscInputFormatter()],
                    keyboardType: TextInputType.number,
                    maxLength: 3,
                    buildCounter: (context,
                            {required currentLength,
                            required isFocused,
                            required maxLength}) =>
                        SizedBox.shrink(),
                    validator: (value) {
                      if (value == null || value.isEmpty) return '';
                      if (!RegExp(r'^\d{3}$').hasMatch(value)) return '';
                      if (value.length < 3) return '';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Billing address',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    borderRadius: BorderRadius.circular(6),
                    color: Colors.white,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: _selectCountry,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              selectedCountry != null
                                  ? selectedCountry!.flagEmoji
                                  : '',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.arrow_drop_down, color: Colors.black),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: firstNameController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'First name',
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: const Color.fromARGB(255, 192, 174, 174)),
                      ),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return '';
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: lastNameController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Last name',
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return '';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: zipController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Postal code',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorStyle: TextStyle(color: Colors.red),
              ),
              keyboardType: TextInputType.text,
              validator: (value) {
                if (value == null || value.isEmpty) return '';
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: mobileController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Mobile',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                prefixText: mobilePrefix,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorStyle: TextStyle(color: Colors.red),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) return '';
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: emailController,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorStyle: TextStyle(color: Colors.red),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) return '';
                if (!value.contains('@')) return '';
                return null;
              },
            ),
            SizedBox(height: 18),
            Text(
              'By continuing, you confirm you’re 18 years or older.',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        setState(() {
                          showErrors = true;
                        });
                        if (_formKey.currentState!.validate()) {
                          _handlePayment();
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0070BA),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                child: isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                          strokeWidth: 2.5,
                        ),
                      )
                    : Text(
                        'Pay €${_getDisplayedPrice()}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    ];
    if (isLoading) {
      stackChildren.add(
        Positioned.fill(
          child: Container(
            color: Colors.black.withOpacity(0.2),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ),
      );
    }
    return Stack(children: stackChildren);
  }

  Future<void> _handlePayment() async {
    setState(() {
      showErrors = true;
      isLoading = true;
    });
    try {
      final amount = _getDisplayedPrice();
      final cardNumber = cardNumberController.text.replaceAll(' ', '');
      String expiry = expiresController.text;
      List<String> parts = expiry.split('/');
      if (parts.length == 2) {
        String month = parts[0];
        String year = parts[1].length == 2 ? '20${parts[1]}' : parts[1];
        expiry = '$year-$month';
      }
      final securityCode = cscController.text;
      final name = '${firstNameController.text} ${lastNameController.text}';
      final addressLine1 = '';
      final adminArea2 = '';
      final adminArea1 = '';
      final postalCode = zipController.text;
      final countryCode = selectedCountry?.countryCode ?? 'US';
      final phoneNumber = mobileController.text;
      final service = TransactionService();
      final result = await service.sendCardPayment(
        amount: amount,
        number: cardNumber,
        expiry: expiry,
        securityCode: securityCode,
        name: name,
        addressLine1: addressLine1,
        adminArea2: adminArea2,
        adminArea1: adminArea1,
        postalCode: postalCode,
        countryCode: countryCode,
        phoneNumber: phoneNumber,
      );

      if (result['status'] == 'SUCCESS') {
        widget.onClose(); // Close the form
        widget.onPaymentSuccess?.call(); // Notify parent to navigate
        return;
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please check your credentials!')),
        );
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Erreur lors de la confirmation du paiement: $e')),
      );
    }
  }

  String _getDisplayedPrice() {
    if (widget.amount != null) {
      return widget.amount!.toStringAsFixed(2);
    }
    if (widget.product != null) {
      final promo = widget.product!.prixPromo;
      final prix = widget.product!.prix;
      double? priceToShow;
      if (promo != null && promo > 0) {
        priceToShow = promo / 100;
      } else {
        priceToShow = prix / 100;
      }
      return priceToShow.toStringAsFixed(2);
    }
    return '';
  }
}
